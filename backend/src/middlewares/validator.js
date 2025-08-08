// middleware/validator.js

const { body, validationResult } = require('express-validator');

// Rule set for the signup endpoint
const signupRules = () => {
  return [
    body('name')
      .trim()
      .notEmpty()
      .withMessage('Name is required.'),

    body('email')
      .isEmail()
      .withMessage('Must be a valid email address.')
      .normalizeEmail(),

    body('password')
      .isLength({ min: 6 })
      .withMessage('Password must be at least 6 characters long.'),
  ];
};

// Rule set for the login endpoint
const loginRules = () => {
  return [
    body('email')
      .isEmail()
      .withMessage('Must be a valid email address.')
      .normalizeEmail(),
    
    body('password')
      .notEmpty()
      .withMessage('Password is required.'),
  ];
};

// Middleware function that checks for validation errors
const validate = (req, res, next) => {
  const errors = validationResult(req);
  if (errors.isEmpty()) {
    return next(); // No errors, proceed to the controller
  }

  // Extract error messages
  const extractedErrors = [];
  errors.array().map(err => extractedErrors.push({ [err.path]: err.msg }));

  // Return a 400 Bad Request response with the errors
  return res.status(400).json({
    errors: extractedErrors,
  });
};

module.exports = {
  signupRules,
  loginRules,
  validate,
};