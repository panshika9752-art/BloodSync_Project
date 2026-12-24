<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Blood Request</title>

<link rel="stylesheet"
	href="<%=request.getContextPath()%>/css/styles.css">

</head>

<body>

	<header>
		<h1>Request Blood</h1>
	</header>

	<section class="form-container">

		<form action="<%=request.getContextPath()%>/HospitalRequestServlet"
			method="post" onsubmit="return validateForm()">

			<label for="hospital_name">Hospital Name:</label> <input type="text"
				id="hospital_name" name="hospital_name" required> <label
				for="blood_type">Required Blood Type:</label> <select
				id="blood_type" name="blood_type" required>

				<option value="A+">A+</option>
				<option value="A-">A-</option>
				<option value="B+">B+</option>
				<option value="B-">B-</option>
				<option value="O+">O+</option>
				<option value="O-">O-</option>
				<option value="AB+">AB+</option>
				<option value="AB-">AB-</option>

			</select> <label for="units">Blood Units:</label> <input type="number"
				id="units" name="requested_units" min="1" required> <label
				for="urgency">Urgency Level:</label> <select id="urgency"
				name="urgency" required>

				<option value="Low">Low</option>
				<option value="Medium">Medium</option>
				<option value="High">High</option>

			</select>

			<%
			String status = (String) request.getAttribute("status");

			if ("success".equals(status)) {
			%>

			<p style="color: green; font-weight: bold;">Blood request
				submitted successfully.</p>

			<%
} else if ("failed".equals(status)) {
%>

			<p style="color: red; font-weight: bold;">Unable to submit your
				request. Please try again.</p>

			<%
}
%>

			<button type="submit">Submit Request</button>

		</form>

	</section>

	<script
		src="<%=request.getContextPath()%>/Javascript/validation/hospital_request.js"></script>

	<%@ include file="/jsp/footer.jsp"%>

</body>
</html>