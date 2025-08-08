// routes/auth.routes.js

const express = require('express');
const router = express.Router();

const authController = require('../controllers/auth.controller.js');
const { signupRules, loginRules, validate } = require('../middlewares/validator');

// Signup Route: Run validation rules, then the validation checker, then the controller
router.post('/signup', signupRules(), validate, authController.signup);

// Login Route: Run validation rules, then the validation checker, then the controller
router.post('/login', loginRules(), validate, authController.login);

module.exports = router;