<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Donor Registration</title>

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/styles.css">

</head>

<body>

	<header>
		<h1>Donor Registration</h1>
	</header>

	<section class="form-container">

		<form action="<%=request.getContextPath()%>/DonorServlet"
			method="post" onsubmit="return validateForm()">

			<label for="name">Full Name:</label> <input type="text" id="name"
				name="name" required> <label for="blood_type">Blood
				Type:</label> <select id="blood_type" name="blood_type" required>

				<option value="A+">A+</option>
				<option value="A-">A-</option>
				<option value="B+">B+</option>
				<option value="B-">B-</option>
				<option value="O+">O+</option>
				<option value="O-">O-</option>
				<option value="AB+">AB+</option>
				<option value="AB-">AB-</option>

			</select> <label for="city">City:</label> <input type="text" id="city"
				name="city" required> <label for="contact">Contact
				Number:</label> <input type="tel" id="contact" name="contact" required>

			<%
			String status = (String) request.getAttribute("status");

			if ("success".equals(status)) {
			%>

			<p style="color: green; font-weight: bold;">Thank you for
				registering as a blood donor!</p>

			<%
			} else if ("failed".equals(status)) {
			%>

			<p style="color: red; font-weight: bold;">Registration failed.
				Please try again.</p>

			<%
}
%>

			<button type="submit">Register</button>

		</form>

	</section>

	<script
		src="<%=request.getContextPath()%>/Javascript/validation/donor_register.js"></script>

	<%@ include file="/jsp/footer.jsp"%>

</body>
</html>