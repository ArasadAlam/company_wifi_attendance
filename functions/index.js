/**
 * Firebase Cloud Functions
 * Notification on Company Entry
 */

const { setGlobalOptions } = require("firebase-functions");
const functions = require("firebase-functions");
const admin = require("firebase-admin");
const logger = require("firebase-functions/logger");

// Firebase Admin init
admin.initializeApp();

// Global options (cost control)
setGlobalOptions({
  maxInstances: 10,
});

// Firestore trigger: jab entry add ho
exports.notifyOnEntry = functions.firestore
  .document("entries/{entryId}")
  .onCreate(async (snapshot, context) => {
    try {
      const entryData = snapshot.data();

      if (!entryData) {
        logger.error("No entry data found");
        return null;
      }

      // Entry time formatting
      const entryTime = entryData.time?.seconds
        ? new Date(entryData.time.seconds * 1000).toLocaleTimeString("en-IN")
        : "Unknown time";

      // Notification payload
      const message = {
        notification: {
          title: "🏢 Company Entry",
          body: `${entryData.userName} ne ${entryTime} par entry ki (${entryData.status})`,
        },
      };

      // Sab users ke FCM tokens lao
      const usersSnapshot = await admin
        .firestore()
        .collection("users")
        .get();

      const tokens = [];
      usersSnapshot.forEach((doc) => {
        const token = doc.data().fcmToken;
        if (token) tokens.push(token);
      });

      if (tokens.length === 0) {
        logger.info("No FCM tokens found");
        return null;
      }

      // Send notification
      await admin.messaging().sendToDevice(tokens, message);
      logger.info("Notification sent successfully", {
        totalTokens: tokens.length,
      });

      return null;
    } catch (error) {
      logger.error("Error sending notification", error);
      return null;
    }
  });
