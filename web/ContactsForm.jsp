<%@page pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <title>Contact Form</title>

        <script>
            function Check() {
                const form = document.CntFrm;

                if (form.t1.value.trim() === "") {
                    alert("Please enter First Name");
                    form.t1.focus();
                    return false;
                }
                if (form.t2.value.trim() === "") {
                    alert("Please enter Last Name");
                    form.t2.focus();
                    return false;
                }
                if (form.t3.value.trim() === "") {
                    alert("Please enter User Name");
                    form.t3.focus();
                    return false;
                }
                const email = form.t3.value.trim();
                if (email.indexOf("@") === -1 || email.indexOf(".") === -1) {
                    alert("Please enter a valid/complete Email Id");
                    form.t3.focus();
                    return false;
                }
                if (form.t4.value.trim() === "") {
                    alert("Please enter Contact No.");
                    form.t4.focus();
                    return false;
                }
                const phone = form.t4.value.trim();
                if (phone.length !== 10 || !/^\d{10}$/.test(phone)) {
                    alert("The mobile No. should be exactly 10 digits and numeric");
                    form.t4.focus();
                    return false;
                }
                if (form.t5.value.trim() === "") {
                    alert("Please enter the permanent Address");
                    form.t5.focus();
                    return false;
                }
                if (form.t6.value.trim() === "") {
                    alert("Please enter the correspondence Address");
                    form.t6.focus();
                    return false;
                }
                if (!form.ck1.checked) {
                    alert("Please agree to all the above information");
                    form.ck1.focus();
                    return false;
                }

                return true;
            }
        </script>

    </head>
    <body>
        <table width="100%" align="center" border="2">
            <tr>
                <td colspan="2"><%@include file="Header.jsp" %></td>
            </tr>

            <tr>
                <td width="10%"><%@include file="Left.jsp" %></td>
                <td width="90%" valign="top" bgcolor="cyan">

                    <form name="CntFrm" onsubmit="return Check();" novalidate>
                        <table width="100%" align="center" border="0">

                            <tr bgcolor="violet">
                                <td align="center" colspan="3"><h2>Contact Form</h2></td>
                            </tr>

                            <tr>
                                <td align="right"><label for="t1">First Name</label></td>
                                <td><input type="text" id="t1" name="t1" required></td>
                                <td>&nbsp;</td>
                            </tr>

                            <tr>
                                <td align="right"><label for="t2">Last Name</label></td>
                                <td><input type="text" id="t2" name="t2" required></td>
                                <td>&nbsp;</td>
                            </tr>

                            <tr>
                                <td align="right"><label for="t3">User Name (Email)</label></td>
                                <td><input type="email" id="t3" name="t3" required></td>
                                <td>&nbsp;</td>
                            </tr>

                            <tr>
                                <td align="right"><label for="t4">Contact No.</label></td>
                                <td><input type="tel" id="t4" name="t4" pattern="\d{10}" required maxlength="10" minlength="10" title="Enter exactly 10 digits"></td>
                                <td>**Please enter personal no. only..**</td>
                            </tr>

                            <tr>
                                <td align="right"><label for="t5">Permanent Address</label></td>
                                <td><textarea id="t5" name="t5" rows="2" cols="25" required></textarea></td>
                                <td>&nbsp;</td>
                            </tr>

                            <tr>
                                <td align="right"><label for="t6">Correspondence Address</label></td>
                                <td><textarea id="t6" name="t6" rows="2" cols="25" required></textarea></td>
                                <td>&nbsp;</td>
                            </tr>

                            <tr>
                                <td align="right">&nbsp;</td>
                                <td>
                                    <input type="checkbox" id="ck1" name="ck1" value="agree" required>
                                    <label for="ck1">I agree to all the above information</label>
                                </td>
                                <td>
                                    <input type="submit" name="bt1" value="Submit">
                                </td>
                            </tr>
                        </table>
                    </form>

                </td>
            </tr>

            <tr>
                <td colspan="2"><%@include file="Bottom.jsp" %></td>
            </tr>
        </table>
    </body>
</html>