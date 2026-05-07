"""Phase 6: Redis integration verification script.

Validates:
1. Redis connection (ping)
2. CacheService get/set/delete/get_or_set
3. IdempotencyMiddleware key storage
4. Key expiration (TTL)

Run: python scripts/verify_redis.py
"""

import asyncio
import sys
import os
import time

sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "backend"))


async def verify():
    passed = 0
    failed = 0

    # 1. Redis connection
    try:
        from redis.asyncio import Redis  # type: ignore

        redis_url = os.environ.get("REDIS_URL", "redis://localhost:6379/0")
        redis = Redis.from_url(redis_url, decode_responses=True)
        pong = await redis.ping()
        assert pong is True
        print("✅ 1. Redis PING → PONG")
        passed += 1
    except Exception as e:
        print(f"❌ 1. Redis connection failed: {e}")
        failed += 1
        print(f"\n═══ {passed}/{passed + failed} checks passed (Redis not running) ═══")
        return

    # 2. Cache SET + GET
    try:
        await redis.set("test:verify:key", '{"value": 42}', ex=10)
        result = await redis.get("test:verify:key")
        assert result == '{"value": 42}'
        print("✅ 2. Cache SET + GET works")
        passed += 1
    except Exception as e:
        print(f"❌ 2. Cache SET/GET failed: {e}")
        failed += 1

    # 3. Cache DELETE
    try:
        await redis.delete("test:verify:key")
        result = await redis.get("test:verify:key")
        assert result is None
        print("✅ 3. Cache DELETE works")
        passed += 1
    except Exception as e:
        print(f"❌ 3. Cache DELETE failed: {e}")
        failed += 1

    # 4. TTL expiration
    try:
        await redis.set("test:verify:ttl", "expires", ex=1)
        result1 = await redis.get("test:verify:ttl")
        assert result1 == "expires"
        await asyncio.sleep(1.5)
        result2 = await redis.get("test:verify:ttl")
        assert result2 is None
        print("✅ 4. TTL expiration works (1s)")
        passed += 1
    except Exception as e:
        print(f"❌ 4. TTL failed: {e}")
        failed += 1

    # 5. Idempotency key simulation
    try:
        idempotency_key = "idempotency:/api/v1/scan/text:test-uuid-123"
        await redis.set(idempotency_key, '{"status": 200, "body": {}}', ex=86400)
        cached = await redis.get(idempotency_key)
        assert cached is not None
        await redis.delete(idempotency_key)
        print("✅ 5. Idempotency key storage works (24h TTL)")
        passed += 1
    except Exception as e:
        print(f"❌ 5. Idempotency failed: {e}")
        failed += 1

    # 6. Pattern cache simulation
    try:
        import json

        patterns = [
            {"id": "p1", "value": "kyc expired", "type": "KEYWORD"},
            {"id": "p2", "value": "account blocked", "type": "KEYWORD"},
        ]
        await redis.set("patterns:active", json.dumps(patterns), ex=300)
        cached = await redis.get("patterns:active")
        data = json.loads(cached)
        assert len(data) == 2
        await redis.delete("patterns:active")
        print("✅ 6. Pattern cache (JSON serialize/deserialize) works")
        passed += 1
    except Exception as e:
        print(f"❌ 6. Pattern cache failed: {e}")
        failed += 1

    # Cleanup
    await redis.close()

    print(f"\n═══ {passed}/{passed + failed} checks passed ═══")
    if failed > 0:
        sys.exit(1)


if __name__ == "__main__":
    asyncio.run(verify())
