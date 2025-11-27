package serveRest.support;

import com.github.javafaker.Faker;

public class FakeData {
    private static final Faker faker = new Faker();

    public static String getEmail() {
        return faker.internet().emailAddress();
    }

    public static String getNome() {
        return faker.name().fullName();
    }

    public static String getSenha() {
        return faker.internet().password();
    }
}
