"""Phase 8: Minimal TFLite phishing model training script.

Creates a simple text classification model using TensorFlow Lite:
1. Trains a binary classifier (phishing vs safe) on pattern-derived features
2. Exports to TFLite format for mobile deployment
3. Generates model metadata for the API

Run: python scripts/train_model.py
Output: storage/models/phishing_v1.tflite
"""

import json
import hashlib
import os
import sys
from pathlib import Path


def generate_training_data():
    """Generate labeled training features from phishing patterns."""
    # Phishing indicators (label=1)
    phishing_keywords = [
        "kyc expired", "account suspended", "urgent action required",
        "click here to verify", "share otp", "you have won",
        "lottery winner", "trai notice", "upi reward",
        "free recharge", "work from home", "delivery failed",
        "account blocked", "verify your identity", "prize money",
        "bank account suspended", "credit card blocked",
        "sim will be deactivated", "update kyc", "send otp",
    ]

    # Safe messages (label=0)
    safe_messages = [
        "meeting at 3pm", "please review the document",
        "happy birthday", "thanks for the update",
        "project deadline is friday", "lunch at noon",
        "see you tomorrow", "great work on the presentation",
        "invoice attached", "quarterly report ready",
        "team standup in 10 minutes", "code review needed",
        "can you help with this bug", "new feature deployed",
        "database backup complete", "server maintenance tonight",
        "welcome to the team", "password changed successfully",
        "your order has been shipped", "appointment confirmed",
    ]

    return phishing_keywords, safe_messages


def extract_features(text: str) -> list[float]:
    """Extract simple numerical features from text."""
    text_lower = text.lower()
    return [
        len(text),                                              # length
        text_lower.count("!"),                                  # exclamation marks
        text_lower.count("?"),                                  # question marks
        1.0 if any(w in text_lower for w in ["urgent", "immediately", "now"]) else 0.0,
        1.0 if any(w in text_lower for w in ["click", "verify", "update"]) else 0.0,
        1.0 if any(w in text_lower for w in ["otp", "pin", "password"]) else 0.0,
        1.0 if any(w in text_lower for w in ["won", "prize", "reward", "cashback"]) else 0.0,
        1.0 if any(w in text_lower for w in ["suspended", "blocked", "locked", "expired"]) else 0.0,
        1.0 if any(w in text_lower for w in ["kyc", "aadhaar", "pan"]) else 0.0,
        1.0 if any(w in text_lower for w in ["trai", "sim", "disconnected"]) else 0.0,
        sum(1 for c in text if c.isupper()) / max(len(text), 1),  # caps ratio
        text_lower.count("http"),                                   # URL count
    ]


def train_and_export():
    """Train a simple model and export to TFLite."""
    try:
        import numpy as np
    except ImportError:
        print("⚠️  NumPy not installed. Creating stub model file instead.")
        _create_stub_model()
        return

    try:
        import tensorflow as tf
    except ImportError:
        print("⚠️  TensorFlow not installed. Creating stub model file instead.")
        _create_stub_model()
        return

    phishing_texts, safe_texts = generate_training_data()

    # Feature extraction
    X_phishing = [extract_features(t) for t in phishing_texts]
    X_safe = [extract_features(t) for t in safe_texts]

    X = np.array(X_phishing + X_safe, dtype=np.float32)
    y = np.array([1.0] * len(X_phishing) + [0.0] * len(X_safe), dtype=np.float32)

    # Shuffle
    indices = np.random.permutation(len(X))
    X, y = X[indices], y[indices]

    # Build model
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(16, activation="relu", input_shape=(12,)),
        tf.keras.layers.Dropout(0.2),
        tf.keras.layers.Dense(8, activation="relu"),
        tf.keras.layers.Dense(1, activation="sigmoid"),
    ])

    model.compile(optimizer="adam", loss="binary_crossentropy", metrics=["accuracy"])
    history = model.fit(X, y, epochs=50, batch_size=8, verbose=0, validation_split=0.2)

    val_acc = history.history.get("val_accuracy", [0])[-1]
    print(f"✅ Model trained — validation accuracy: {val_acc:.2%}")

    # Export to TFLite
    output_dir = Path("storage/models")
    output_dir.mkdir(parents=True, exist_ok=True)
    output_path = output_dir / "phishing_v1.tflite"

    converter = tf.lite.TFLiteConverter.from_keras_model(model)
    converter.optimizations = [tf.lite.Optimize.DEFAULT]
    tflite_model = converter.convert()

    output_path.write_bytes(tflite_model)
    file_hash = hashlib.sha256(tflite_model).hexdigest()

    print(f"✅ TFLite model exported: {output_path}")
    print(f"   Size: {len(tflite_model):,} bytes")
    print(f"   Hash: {file_hash}")

    # Write metadata
    metadata = {
        "version": "1.0.0",
        "platform": "ANDROID",
        "file_path": str(output_path),
        "file_size": len(tflite_model),
        "file_hash": file_hash,
        "accuracy": float(val_acc),
        "features": 12,
        "feature_names": [
            "text_length", "exclamation_count", "question_count",
            "urgency_indicator", "action_indicator", "credential_indicator",
            "reward_indicator", "threat_indicator", "kyc_indicator",
            "telecom_indicator", "caps_ratio", "url_count",
        ],
    }
    metadata_path = output_dir / "phishing_v1_metadata.json"
    metadata_path.write_text(json.dumps(metadata, indent=2))
    print(f"✅ Metadata: {metadata_path}")


def _create_stub_model():
    """Create a stub model file when TensorFlow is not available."""
    output_dir = Path("storage/models")
    output_dir.mkdir(parents=True, exist_ok=True)

    stub_path = output_dir / "phishing_v1.tflite"
    stub_data = b"STUB_TFLITE_MODEL_v1"
    stub_path.write_bytes(stub_data)
    file_hash = hashlib.sha256(stub_data).hexdigest()

    metadata = {
        "version": "0.1.0-stub",
        "platform": "ANDROID",
        "file_path": str(stub_path),
        "file_size": len(stub_data),
        "file_hash": file_hash,
        "accuracy": 0.0,
        "note": "Stub model — install tensorflow to generate real model",
    }
    metadata_path = output_dir / "phishing_v1_metadata.json"
    metadata_path.write_text(json.dumps(metadata, indent=2))
    print(f"✅ Stub model created: {stub_path}")
    print(f"✅ Metadata: {metadata_path}")


if __name__ == "__main__":
    train_and_export()
