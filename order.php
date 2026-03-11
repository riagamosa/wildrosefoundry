    <h2>Enter Your Information</h2>
    <form method="post" action="processorder.php">
        <fieldset>
            <legend>Enter your information</legend>

            <label for="first">First name</label>
            <input type="text" name="first" id="first" class="inputtext" required>

            <label for="last">Last name</label>
            <input type="text" name="last" id="last" class="inputtext" required>

            <label for="phone">Phone number</label>
            <input type="tel" name="phone" id="phone" class="inputtext" required pattern="[1-9]{1}[0-9]{9}">

            <label for="email">Email</label>
            <input type="text" name="email" id="email" class="inputtext" required>
        </fieldset>
        <input type="submit" class="inputsubmit" value="Place order">
    </form>