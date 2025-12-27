const express = require("express");
const bodyParser = require("body-parser");
const sgMail = require("@sendgrid/mail");
const cors = require("cors");

const app = express();
const PORT = process.env.PORT || 3000;

app.use(cors());
app.use(bodyParser.json());

sgMail.setApiKey("N8RSPP3JL5EH27WAX75HPPPP"); // Replace with your SendGrid key

app.post("/send-email", async (req, res) => {
  const { requestedByEmail, recipientEmail } = req.body;

  const msg = {
    to: recipientEmail,
    from: "emanshahid0804@gmail.com", // Verified in SendGrid
    subject: "Blood Donation Request",
    text: `You have a new blood donation request from ${requestedByEmail}.`,
    replyTo: requestedByEmail,
  };

  try {
    await sgMail.send(msg);
    res.status(200).send({ success: true, message: "Email sent!" });
  } catch (error) {
    console.error(error);
    res.status(500).send({ success: false, error: error.toString() });
  }
});

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});
