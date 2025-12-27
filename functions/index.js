const functions = require("firebase-functions");
const admin = require("firebase-admin");
const sgMail = require("@sendgrid/mail");

admin.initializeApp();

// Use Firebase config instead of hardcoding API key
sgMail.setApiKey("N8RSPP3JL5EH27WAX75HPPPP");

exports.sendRequestEmail = functions.database
  .ref("/requests/{requestId}")
  .onCreate(async (snapshot, context) => {
    const requestData = snapshot.val();

    const msg = {
      to: requestData.recipientEmail,
      from: "emanshahid0804@gmail.com", // must be verified in SendGrid
      subject: "Blood Donation Request",
      text: `You have a new blood donation request from ${requestData.requestedByEmail}.`,
      replyTo: requestData.requestedByEmail,
    };

    try {
      await sgMail.send(msg);
      console.log("Email sent via SendGrid to:", requestData.recipientEmail);
    } catch (error) {
      console.error("SendGrid error:", error.toString());
    }
  });
