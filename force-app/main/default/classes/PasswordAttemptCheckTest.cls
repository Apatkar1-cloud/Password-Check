@IsTest
private class PasswordAttemptCheckTest {

    @IsTest
    static void testCorrectPassword() {
        PasswordAttemptCheck.attemptCounter = 1;
        String result = PasswordAttemptCheck.handlePasswordAttempts('Apatkar@123');
        System.assertEquals('Correct Password', result, 'Should return correct password message');
    }

    @IsTest
    static void testIncorrectPasswordWithinLimit() {
        PasswordAttemptCheck.attemptCounter = 1;
        String result1 = PasswordAttemptCheck.handlePasswordAttempts('wrong1');
        System.assertEquals('Incorrect Password', result1, 'First wrong attempt should be incorrect password');
        System.assertEquals(2, PasswordAttemptCheck.attemptCounter, 'Counter should increment after wrong attempt');

        String result2 = PasswordAttemptCheck.handlePasswordAttempts('wrong2');
        System.assertEquals('Incorrect Password', result2, 'Second wrong attempt should still be incorrect password');
        System.assertEquals(3, PasswordAttemptCheck.attemptCounter, 'Counter should increment again');
    }

    @IsTest
    static void testExceedMaxAttempts() {
        PasswordAttemptCheck.attemptCounter = 4;
        String result = PasswordAttemptCheck.handlePasswordAttempts('anotherWrong');
        System.assertEquals('Maximum limit reahced', result, 'When counter > 3, should return max limit message');
    }
}
