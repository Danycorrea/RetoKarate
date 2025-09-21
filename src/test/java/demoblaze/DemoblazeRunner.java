package demoblaze;

import com.intuit.karate.junit5.Karate;

class DemoblazeRunner {

    @Karate.Test
    Karate testKarate() {
        return Karate.run("classpath:demoblaze/demoblaze_auth.feature");
    }

}
