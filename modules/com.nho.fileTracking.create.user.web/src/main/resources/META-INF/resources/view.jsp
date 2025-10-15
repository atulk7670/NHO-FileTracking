<%@ include file="/init.jsp" %>
<portlet:resourceURL var="settingCaptachaChallangeUrl" id="setting/captacha/challange/url"></portlet:resourceURL>
<portlet:resourceURL var="challengeVerificationUrl" id="/challenge/verification/url"></portlet:resourceURL>
<portlet:resourceURL var="userDataInfo" id="/user/Data/Info"></portlet:resourceURL>
<portlet:resourceURL var="fetchingLiferayRole" id="/fetching/liferay/role"></portlet:resourceURL>
<portlet:resourceURL var="fetchingDepartments" id="/fetching/departments"></portlet:resourceURL>
<portlet:resourceURL var="gettingUserList" id="/getting/user/list"></portlet:resourceURL>
<portlet:resourceURL var="editUserDetails" id="/edit/user/details"></portlet:resourceURL>
<portlet:resourceURL var="deleteUser" id="/delete/user"></portlet:resourceURL>
<style>
.user-management {
    background: linear-gradient(135deg, #0a1f44 0%, #1e3a8a 100%);
    color: #f8fafc;
    line-height: 1.6;
    min-height: 100vh;
    padding: 0px;
    font-family: 'Inter', sans-serif;
}

.user-management .form-content {
    max-width: 1366px;
    margin: 0 auto;
    background: rgba(255, 255, 255, 0.08);
    backdrop-filter: blur(10px);
    border-radius: 16px;
    padding: 18px;
    border: 1px solid rgba(255, 255, 255, 0.1);
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
}

.user-management .top-image-intro {
    margin-bottom: 30px;
    text-align: center;
}

.user-management .heading-top h2 {
    font-size: 1.5rem;
    font-weight: 700;
    margin-bottom: 5px;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
    color: #f8fafc;
}

.user-management .heading-top h2 i {
    color: #f59e0b;
}

.user-management .form-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 20px;
    margin-bottom: 25px;
}

.user-management .form-group {
    margin-bottom: 20px;
}

.user-management .form-group:last-child {
    grid-column: 1 / -1;
}

.user-management .form-label {
    display: block;
    margin-bottom: 8px;
    font-weight: 600;
    color: #f8fafc;
}

/* Input with Icon Styles */
.user-management .input-with-icon {
    position: relative;
}

.user-management .input-icon {
    position: absolute;
    left: 15px;
    top: 50%;
    transform: translateY(-50%);
    color: #cbd5e1;
    z-index: 2;
}

.user-management .form-control {
    width: 100%;
    padding: 15px 15px 15px 45px;
    background: rgba(255, 255, 255, 0.1);
    border: 1px solid rgba(255, 255, 255, 0.2);
    border-radius: 12px;
    font-size: 1rem;
    color: #f8fafc;
    height: inherit !important;
    transition: all 0.3s ease;
    font-family: 'Inter', sans-serif;
}

.user-management .form-control:focus {
    outline: none !important;
    border-color: #f59e0b !important;
    box-shadow: 0 0 0 3px rgba(245, 158, 11, 0.3) !important;
    background: rgba(255, 255, 255, 0.15) !important;
}

.user-management .form-control::placeholder {
    color: #cbd5e1;
    opacity: 1;
}

/* Select Styles */
.user-management .select-wrapper {
    position: relative;
}

.user-management select.form-control {
    appearance: none;
    background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='white' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
    background-repeat: no-repeat;
    background-position: right 15px center;
    background-size: 16px;
    cursor: pointer;
    padding-right: 45px;
}

.user-management select.form-control option {
    background-color: #0a1f44;
    color: #f8fafc;
    padding: 10px;
}

/* Password Box Styles */
.user-management .password-box {
    position: relative;
}

.user-management .eye-icon {
    position: absolute;
    right: 15px;
    top: 50%;
    transform: translateY(-50%);
    color: #cbd5e1;
    cursor: pointer;
    transition: color 0.3s ease;
    z-index: 2;
}

.user-management .eye-icon:hover {
    color: #f59e0b;
}
/* Captcha Styles */
.user-management .captcha-container {
    display: flex;
    gap: 15px;
    align-items: center;
}

.user-management .captcha-images {
    display: flex;
    gap: 10px;
    align-items: center;
}

.user-management .captcha-img {
    width: 120px;
    height: 40px;
    border-radius: 8px;
    border: 1px solid rgba(255, 255, 255, 0.2);
    background: rgba(255, 255, 255, 0.1);
}

.user-management .refresh {
    cursor: pointer;
}

.user-management .refresh:hover {
    transform: rotate(180deg);
}

/* Submit Button */
.user-management .submit-btn {
    background: linear-gradient(135deg, #f59e0b 0%, #fbbf24 100%);
    color: #0a1f44;
    border: none;
    padding: 15px 30px;
    border-radius: 12px;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    font-family: 'Inter', sans-serif;
}

.user-management .submit-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(245, 158, 11, 0.4);
}

/* User Table Styles */
/* DataTable Container */
.user-management .dt-container {
    background: transparent;
}

.user-management .dt-table {
    width: 100%;
    border-collapse: collapse;
    color: #f8fafc;
    background: transparent;
}

/* Table Head */
.user-management .dt-table thead {
    background: rgba(255, 255, 255, 0.1);
}

.user-management .dt-table th {
    padding: 15px 12px;
    text-align: left;
    font-weight: 600;
    color: #fbbf24;
    border-bottom: 2px solid rgba(255, 255, 255, 0.1);
    font-size: 13px;
    text-transform: uppercase;
    letter-spacing: 0.5px;
    background: rgba(255, 255, 255, 0.1);
}

/* Table Body with Scroll */
.user-management .dt-container div.dt-layout-row{
 display:block;
}
.user-management .dt-layout-table {
    max-height: 400px;
    overflow-y: auto;
    border-radius: 8px;
}

.user-management .dt-table td {
    padding: 12px;
    border-bottom: 1px solid rgba(255, 255, 255, 0.05);
    font-size: 13px;
    background: transparent;
    color: #f8fafc;
}
.user-management .dt-table .dt-type-numeric{
 text-align:center;
}

.user-management .dt-table tbody tr {
    transition: all 0.3s ease;
}

.user-management .dt-table tbody tr:hover {
    background: rgba(255, 255, 255, 0.05);
}

/* Action Buttons */
.user-management .dt-actions {
    display: flex;
    gap: 6px;
    justify-content: center;
}

.user-management .dt-action-btn {
    background: rgba(255, 255, 255, 0.1);
    border: 1px solid rgba(255, 255, 255, 0.2);
    border-radius: 6px;
    padding: 8px;
    cursor: pointer;
    transition: all 0.3s ease;
    color: #cbd5e1;
    display: flex;
    align-items: center;
    justify-content: center;
    width: 32px;
    height: 32px;
}

.user-management .dt-action-btn:hover {
    transform: translateY(-1px);
}

.user-management .dt-action-btn.edit:hover {
    background: rgba(245, 158, 11, 0.2);
    border-color: rgba(245, 158, 11, 0.4);
    color: #f59e0b;
}

.user-management .dt-action-btn.delete:hover {
    background: rgba(239, 68, 68, 0.2);
    border-color: rgba(239, 68, 68, 0.4);
    color: #ef4444;
}

/* Pagination */
.user-management .dt-paging {
    margin-top: 15px;
}

.user-management .dt-paging-button {
    background: rgba(255, 255, 255, 0.1);
    border: 1px solid rgba(255, 255, 255, 0.2);
    border-radius: 6px;
    padding: 6px 12px;
    color: #f8fafc;
    transition: all 0.3s ease;
    margin: 0 2px;
    cursor: pointer;
    font-size: 13px;
}

.user-management .dt-paging-button:hover:not(.disabled) {
    background: rgba(255, 255, 255, 0.2);
    border-color: rgba(255, 255, 255, 0.3);
}

.user-management .dt-paging-button.current {
    background: linear-gradient(135deg, #f59e0b 0%, #fbbf24 100%);
    border-color: #f59e0b;
    color: #0a1f44;
    font-weight: 600;
}

.user-management .dt-paging-button.disabled {
    opacity: 0.5;
    cursor: not-allowed;
}

/* Info Text */
.user-management .dt-info {
    color: #cbd5e1;
    padding: 8px 0;
    font-size: 13px;
}

/* Length Select */
.user-management .dt-length select.dt-input {
    background: rgba(255, 255, 255, 0.1);
    border: 1px solid rgba(255, 255, 255, 0.2);
    border-radius: 6px;
    color: #f8fafc;
    padding: 4px 8px;
    font-size: 13px;
}

.user-management .dt-length label {
    color: #cbd5e1;
    font-size: 13px;
}

/* Search Input */
.user-management .dt-search input.dt-input {
    background: rgba(255, 255, 255, 0.1);
    border: 1px solid rgba(255, 255, 255, 0.2);
    border-radius: 6px;
    color: #f8fafc;
    padding: 6px 10px;
    font-size: 13px;
}

.user-management .dt-search label {
    color: #cbd5e1;
    font-size: 13px;
}

/* Scrollbar Styling */
.user-management .dt-layout-table::-webkit-scrollbar {
    width: 6px;
}

.user-management .dt-layout-table::-webkit-scrollbar-track {
    background: rgba(255, 255, 255, 0.1);
    border-radius: 3px;
}

.user-management .dt-layout-table::-webkit-scrollbar-thumb {
    background: rgba(255, 255, 255, 0.3);
    border-radius: 3px;
}

.user-management .dt-layout-table::-webkit-scrollbar-thumb:hover {
    background: rgba(255, 255, 255, 0.5);
}

/* Action Buttons */
.user-management .dt-actions {
    display: flex;
    gap: 8px;
    justify-content: center;
}

.user-management .dt-action-btn {
    background: rgba(255, 255, 255, 0.1);
    border: 1px solid rgba(255, 255, 255, 0.2);
    border-radius: 8px;
    padding: 10px;
    cursor: pointer;
    transition: all 0.3s ease;
    color: #cbd5e1;
    display: flex;
    align-items: center;
    justify-content: center;
    width: 36px;
    height: 36px;
}

.user-management .dt-action-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
}

.user-management .dt-action-btn.edit:hover {
    background: rgba(245, 158, 11, 0.2);
    border-color: rgba(245, 158, 11, 0.4);
    color: #f59e0b;
}

.user-management .dt-action-btn.delete:hover {
    background: rgba(239, 68, 68, 0.2);
    border-color: rgba(239, 68, 68, 0.4);
    color: #ef4444;
}

/* Hide the original select */
.user-management .select2-hidden-accessible {
    display: none;
}

/* Select2 container - match other form fields */
.user-management .select2-container {
    width: 100% !important;
}

.user-management .select2-selection--multiple {
    background: rgba(255, 255, 255, 0.1) !important;
    border: 1px solid rgba(255, 255, 255, 0.2) !important;
    border-radius: 12px !important;
    min-height: 52px !important;
    padding: 8px 12px !important;
    font-family: 'Inter', sans-serif !important;
}

.user-management .select2-selection--multiple:focus {
    outline: none !important;
    border-color: #f59e0b !important;
    box-shadow: 0 0 0 3px rgba(245, 158, 11, 0.3) !important;
}

/* Selected choices */
.user-management .select2-selection__choice {
    background: rgba(245, 158, 11, 0.2) !important;
    border: 1px solid rgba(245, 158, 11, 0.3) !important;
    color: #fbbf24 !important;
    border-radius: 6px !important;
    margin: 2px !important;
    font-size: 13px !important;
}

.user-management .select2-selection__choice__remove {
    color: #fbbf24 !important;
    margin-right: 4px !important;
}

/* Search input */
.user-management .select2-search__field {
    background: transparent !important;
    border: none !important;
    color: #f8fafc !important;
    padding: 0 !important;
    margin: 0 !important;
    font-size:1rem !important;
}

.user-management .select2-search__field::placeholder {
    color: #cbd5e1 !important;
}

/* Dropdown */
.user-management .select2-dropdown {
    background: #0a1f44 !important;
    border: 1px solid rgba(255, 255, 255, 0.2) !important;
    border-radius: 12px !important;
}

.user-management .select2-results__option {
    color: #f8fafc !important;
    padding: 10px 15px !important;
}

.user-management .select2-results__option--highlighted {
    background: rgba(245, 158, 11, 0.2) !important;
    color: #fbbf24 !important;
}

.user-management .select2-results__option[aria-selected=true] {
    background: rgba(245, 158, 11, 0.3) !important;
    color: #fbbf24 !important;
}

/* Validation Messages */
.user-management .error-text {
    color: #ef4444;
    font-size: 12px;
    margin-top: 5px;
    display: block;
}

.user-management .success-text {
    color: #10b981;
    font-size: 12px;
    margin-top: 5px;
    display: block;
}

.user-management .hide {
    display: none;
}

/* Responsive Design */
@media (max-width: 1024px) {
    .user-management .form-grid {
        grid-template-columns: 1fr;
        gap: 20px;
    }
    
    .user-management .captcha-container {
        flex-direction: column;
        align-items: stretch;
        gap: 15px;
    }
    
    .user-management .captcha-images {
        justify-content: center;
    }
}

@media (max-width: 768px) {
    .user-management {
        padding: 15px;
    }
    
    .user-management .form-content {
        padding: 20px;
    }
    
    .user-management .user-table {
        padding: 20px;
    }
    
    .user-management .heading-top h2 {
        font-size: 1.3rem;
    }
    
    .user-management .dt-table {
        font-size: 12px;
    }
    
    .user-management .dt-table th,
    .user-management .dt-table td {
        padding: 10px 15px;
    }
}
</style>

<section class="user-management">
    <div class="form-content">
        <div class="top-image-intro">
            <div class="heading-top">
                <h2><i class="fas fa-users"></i> User Management</h2>
            </div>
        </div>
        <div class="form-grid">
            <div class="form-group">
                <label class="form-label" for="first-name">First Name</label>
                <div class="input-with-icon">
                    <i class="fas fa-user input-icon"></i>
                    <input type="text" class="form-control" placeholder="Enter first name" id="first-name" name="first-name" required>
                </div>
                <span id="first-name-validation" class="hide error-text">Please enter your first name</span>
            </div>
            
            <div class="form-group">
                <label class="form-label" for="last-name">Last Name</label>
                <div class="input-with-icon">
                    <i class="fas fa-user input-icon"></i>
                    <input type="text" class="form-control" placeholder="Enter last name" id="last-name" name="last-name" required>
                </div>
                <span id="last-name-validation" class="hide error-text">Please enter your last name</span>
            </div>
            
            <div class="form-group">
                <label class="form-label" for="email">Email Address</label>
                <div class="input-with-icon">
                    <i class="fas fa-envelope input-icon"></i>
                    <input type="text" class="form-control" placeholder="brooklynSimmons@example.com" id="email" name="email" required>
                </div>
                <span id="email-validation" class="hide error-text"></span>
            </div>
            
            <div class="form-group">
                <label class="form-label" for="role">Role</label>
                <div class="input-with-icon">
                    <select class="form-control select2" multiple="multiple" id="role" name="role" required></select>
                </div>
                <span id="role-validation" class="hide error-text">Please select a role</span>
            </div>
            
            <div class="form-group">
                <label class="form-label" for="department">Department</label>
                <div class="input-with-icon">
                    <i class="fas fa-building input-icon"></i>
                    <select class="form-control select2" id="department" name="department" required>
                        <option selected disabled>Select Department</option>
                    </select>
                </div>
                <span id="department-validation" class="hide error-text">Please enter your department</span>
            </div>
            
            <div class="form-group">
                <label class="form-label" for="password">Password</label>
                <div class="input-with-icon password-box">
                    <i class="fas fa-lock input-icon"></i>
                    <input type="password" class="form-control" placeholder="Password" id="password" name="password" required>
                    <span class="eye-icon" id="toggle-password">
                        <i id="eye-icon" class="fas fa-eye"></i>
                    </span>
                </div>
                <span id="password-validation" class="hide error-text">Please enter your password</span>
            </div>
            
            <div class="form-group">
                <label class="form-label" for="confirm-password">Confirm Password</label>
                <div class="input-with-icon password-box">
                    <i class="fas fa-lock input-icon"></i>
                    <input type="password" class="form-control" placeholder="Confirm Password" id="confirm-password" name="confirm-password" required>
                    <span class="eye-icon" id="toggle-confirm-password">
                        <i id="confirm-eye-icon" class="fas fa-eye"></i>
                    </span>
                </div>
                <span id="confirm-password-validation" class="hide error-text">Passwords do not match</span>
            </div>
            
            <div class="form-group">
                <label class="form-label">Captcha</label>
                <div class="captcha-container">
                    <div class="captcha-images">
                        <img id="captchaImage" alt="captcha" src="/documents/d/asset-library-42997/refresh" class="captcha-img">
                        <i class="fas fa-sync-alt refresh" id="refresh-captcha-btn"></i>
                    </div>
                    <div style="flex: 1;">
                        <input class="form-control" type="text" placeholder="Enter Captcha" name="captcha-solved-text" id="captcha-solved-text">
                        <span id="captcha-message" class="hide error-text">Please enter valid captcha</span>
                        <span id="captcha-success-message" class="hide success-text">Verified successfully</span>
                    </div>
                </div>
            </div>
            
            <div class="form-group" style="display: flex; align-items: flex-end;">
                <button class="submit-btn" id="submit-btn" onclick="validatingCaptcha()">
                    <i class="fas fa-user-plus"></i> Add User
                </button>
            </div>
        </div>
        
        <div class="user-table data-table-box">
            <table id="user-list-table" class="dt-table display" style="width: 100%">
                <thead>
                    <tr>
                        <th> Sr. No.</th>
                        <th> Name</th>
                        <th> Email</th>
                        <th> Roles</th>
                        <th> Department</th>
                        <th> Actions</th>
                    </tr>
                </thead>
                <tbody id="user-list">
                    <!-- Dynamic content goes here -->
                </tbody>
            </table>
    
            <input type="hidden" id="captchaToken" name="captchaToken" />
        </div>
    </div>
</section>
<script>

document.addEventListener("keydown", function(e) {
    if (e.key === "Enter") { 
        e.preventDefault(); 
        document.getElementById("submit-btn").click();
    }
});

var deleteUserId = null;
var deleteRowReference = null;
$(document).ready(function() {
	settingCaptcha();
	fetchingRole("");
 	fetchingDepartments(""); 
	new DataTable('#user-list-table', {
	        columnDefs: [
	            {
	                targets: [0],
	                orderData: [0, 1]
	            },
	            {
	                targets: [1],
	                orderData: [1, 0]
	            },
	            {
	                targets: [4],
	                orderData: [4, 0]
	            }
	        ]
	    });
	gettingUserList();
	$(".data-table-box").find(".dt-layout-row").first().addClass("hide");
});
$("#refresh-captcha-btn").on('click', function() {
	settingCaptcha();
});
function settingCaptcha() {
	$.ajax({
		type : "POST",
		url : "${settingCaptachaChallangeUrl}",
		data : {
			"<portlet:namespace/>initiated" : "initiated",
		},
		async : false,
		success : function(data) {
			var captchaBase64 = data.APP_DATA[0]; // Get Base64 image
			var captchaToken = data.APP_DATA[1]; // Get CAPTCHA token
			$('#captchaImage').attr('src',
					'data:image/png;base64,' + captchaBase64);
			$('#captchaToken').val(captchaToken);
		},
		error : function(data) {
		},
	});
}
var captchaFlag = true
function validatingCaptcha() {
	$("#submit-btn").prop('disabled', true);
	solvedText = $('#captcha-solved-text').val();
	captchaToken = $('#captchaToken').val();
	$.ajax({
		type : "POST",
		url : "${challengeVerificationUrl}",
		data : {
			"<portlet:namespace/>solvedText" : solvedText,
			"<portlet:namespace/>captchaToken" : captchaToken,
		},
		success : function(data) {
			var resCode = data.APP_DATA;
			if (resCode !== 204) {
				$("#captcha-message").removeClass("hide");
				$("#captcha-success-message").addClass("hide");
				settingCaptcha();
				captchaFlag = false;
				fieldValidation();
				$("#submit-btn").prop('disabled', false);
			} else {
				$("#captcha-success-message").removeClass("hide");
				captchaFlag = true;
				fieldValidation();
				$("#captcha-message").addClass("hide");
				$("#submit-btn").prop('disabled', false);
			}
		},
		error : function(data) {
		},
	});
}
function addingUser() {
	firstName = $("#first-name").val();
	lastName = $("#last-name").val();
	email = $("#email").val();
	password = $("#password").val();
	confirmPassword = $("#confirm-password").val();
	department = $("#department").val();
	  var subCategory = $("#role").select2('data');
	  var selectedSubCategories = [];
	  $(subCategory).each(function(i){
		  selectedSubCategories.push(subCategory[i].text);
	  });
	  var subCategoryValues=selectedSubCategories.toString();
	$.ajax({
		type : "POST",
		url : "${userDataInfo}",
		data : {
			"<portlet:namespace/>firstName" : firstName,
			"<portlet:namespace/>lastName" : lastName,
			"<portlet:namespace/>email" : email,
			"<portlet:namespace/>password" : password,
			"<portlet:namespace/>confirmPassword" : confirmPassword,
			"<portlet:namespace/>department" : department,
			"<portlet:namespace/>roleVal" : subCategoryValues,
		},
		async : false,
		success : function(registrationStatus) {
			if (registrationStatus != null) {
				var response=registrationStatus.response;
				console.log("Response of User :"+response);
				if(response=="0"){
					$("#email-validation").addClass("hide");
					$("#captcha-success-message").addClass("hide");
					Liferay.Util.openToast({message: "User created successfully", type: 'success'});
					gettingUserList();
					$("#email-validation").text("");
					$("#first-name").val("");
					$("#last-name").val("");
					$("#email").val("");
					$("#role").val("");
					$("#password").val("");
					$("#confirm-password").val("");
					$("#department").val("");
					$("#captcha-solved-text").val("");
					$("#consultant").val("");
					$("#role").empty();
					fetchingRole("");
				}else if(response=="1"){
					$("#email-validation").removeClass("hide");
					$("#email-validation").text("Email ID already exists");
				}
			}
		},
		error : function(data) {
		},
	});
}
 function fetchingRole(type) {
		$.ajax({
			type : "POST",
			url : "${fetchingLiferayRole}",
			async : false,
			success : function(data) {
				var response = data.APP_DATA;
				if (type == "edit") {
					$("#edit-role").empty();
					$.each(response, function(index, entry) {
						var option = '<option value="' + entry.roleId + '">' + entry.roleName + '</option>';
						$("#edit-role").append(option);
					});
				} else {
					$("#role").empty();
					$.each(response, function(index, entry) {
						var option = '<option value="' + entry.roleId + '">' + entry.roleName + '</option>';
						$("#role").append(option);
					});
				}
				if (!$('#role').hasClass('select2-hidden-accessible')) {
				    $('#role').select2({
				        placeholder: "Please Select a role",
				        allowClear: true,
				    });
				}

				if (!$('#edit-role').hasClass('select2-hidden-accessible')) {
				    $('#edit-role').select2({
				        placeholder: "Please Select a role",
				        allowClear: true,
				        width: "100%"
				    });
				}

			},
			error : function(data) {
				console.error("Error fetching roles", data);
			},
		});
	}

 function fetchingDepartments(type) {
	$.ajax({
		type : "POST",
		url : "${fetchingDepartments}",
		async : false,
		success : function(data) {
			var response = data.APP_DATA;
			if(type=="edit"){
				$("#edit-department").empty();
				$("#edit-department").append('<option value="" selected disabled>Select Departments</option>'); // default
				$.each(response, function(index, entry) {
					var option = '<option value="' + entry.organizationId + '">'
							+ entry.organizationName + '</option>';
					$("#edit-department").append(option);
				});
			}else{
				$("#department").empty();
				$("#department").append('<option value="" selected disabled>Select Departments</option>'); // default
				$.each(response, function(index, entry) {
					var option = '<option value="' + entry.organizationId + '">'
							+ entry.organizationName + '</option>';
					$("#department").append(option);
				});
			}
			
		},
		error : function(data) {
			console.error("Error fetching departments", data);
		},
	});
}
submit = true;
function fieldValidation() {
	submit = true;
	firstName = $("#first-name").val();
	if (!firstName) {
		$("#first-name-validation").removeClass("hide")
		submit = false;
	} else {
		$("#first-name-validation").addClass("hide")
	}
	lastName = $("#last-name").val();
	if (!lastName) {
		$("#last-name-validation").removeClass("hide")
		submit = false;
	} else {
		$("#last-name-validation").addClass("hide");
	}
	
	role = $("#role").val();
	if (!role || role.length === 0) {
		$("#role-validation").removeClass("hide")
		submit = false;
	} else {
		$("#role-validation").addClass("hide");
	}
	
	department = $("#department").val();
	if (!department) {
		$("#department-validation").removeClass("hide")
		submit = false;
	} else {
		$("#department-validation").addClass("hide");
	}
		
	email = $("#email").val();
	if (!email) {
		$("#email-validation").removeClass("hide");
		$("#email-validation").text("Please enter your email");
		submit = false;
	} else {
		$("#email-validation").addClass("hide");
	}
	password = $("#password").val();
	confirmPassword = $("#confirm-password").val();
	if (!password) {
		$("#password-validation").removeClass("hide");
		submit = false;
	} else {
		$("#password-validation").addClass("hide");
	}

	if (password !== confirmPassword || !confirmPassword) {
		$("#confirm-password-validation").removeClass("hide");
		submit = false;
	} else {
		$("#confirm-password-validation").addClass("hide");
	}

	if (!captchaFlag) {
		submit = false;
	}
	if (submit) {
		addingUser();
	}
}
function gettingUserList() {
	$.ajax({
		type : "POST",
		url : "${gettingUserList}",
		data : {
			"<portlet:namespace/>userList" : "userList",
		},
		async : false,
		success: function (data) {
		    var response = data.APP_DATA;
		    var table = $("#user-list-table").DataTable();
		    table.clear(); 
		    var counter = 1;
		    var reversedArray = response.reverse();

		    $.each(reversedArray, function (index, user) {
		    	let roles = "";
		    	if (Array.isArray(user.role)) {
		    		  roles = user.role
		    		    .filter(r => r.name !== "User"&& r.name !== "Portal Content Reviewer")
		    		    .map(r => r.name)
		    		    .join(", ");
		    		}
		    	let roleIds = [];

		    	if (Array.isArray(user.role)) {
		    	    user.role.forEach(r => {
		    	        if (r.name !== "User" && r.name !== "Portal Content Reviewer") {
		    	            roleIds.push(r.roleId);   // Store roleId
		    	        }
		    	    });
		    	}
		        var rowNode = table.row.add([
		            counter,
		            user.name,
		            user.email,
		            roles,
		            user.department || "Not Available",
		            '<div class="dt-actions">' +
                    '<button class="dt-action-btn edit" onclick="editRow(this, ' + user.userId + ')"><i class="fas fa-edit"></i></button>' +
                    '<button class="dt-action-btn delete" onclick="deleteRow(this, ' + user.userId + ')"><i class="fas fa-trash"></i></button>' +
                    '</div>'
		        ]).draw(false).node(); // Get row reference
		        $(rowNode).find('td:eq(4)').attr('data-id', user.departmentId);
		        $(rowNode).find('td:eq(3)').attr('data-id', roleIds.join(","));

		        counter++;
		    });
		},

		error : function(data) {
		},
	});
}
async function editRow(button, userId) {

	fetchingRole("edit");
	fetchingDepartments("edit"); 
    var row = $(button).closest("tr");
    var fullName = row.find("td:eq(1)").text().trim();
    var firstName = fullName.split(" ")[0];
    var lastName = fullName.split(" ").slice(1).join(" ");
    $('#edit-first-name').val(firstName);
    $('#edit-last-name').val(lastName);
    var email = row.find("td:eq(2)").text().trim();
    var role = row.find("td:eq(3)").text().trim();
    var roleIdsStr = row.find("td:eq(3)").data("id"); 
    var department = row.find("td:eq(4)").data("id");
    var consultant =row.find("td:eq(5)").text().trim();
    $("#original-role-val").val(role);
    $("#original-email-val").val(email);
    $('#edit-user-id').val(userId);
    $('#edit-email').val(email);
    $('#edit-department').val(department); 
    $('#edit-consultant').val(consultant);
    //$('#edit-role').val(role);
    $('#edit-password').val('');
    $('#edit-confirm-password').val('');
    $('#editUserModal').modal('show');
    if (roleIdsStr === undefined || roleIdsStr === null) {
        roleIdsStr = "";
    } else if (typeof roleIdsStr !== "string") {
        roleIdsStr = roleIdsStr.toString();
    }
    var roleArray = roleIdsStr.length > 0 ? roleIdsStr.split(',').map(item => item.trim()) : [];
    $('#edit-role').val(roleArray).trigger('change');
    $('#editUserModal').on('shown.bs.modal', function () {
    	if (!$('#edit-role').hasClass('select2-hidden-accessible')) {
    	    $('#edit-role').select2({
    	        dropdownParent: $('#editUserModal')
    	    });
    	}
    });
}
function editUser(){
		submitEdit = true;
		userId=$('#edit-user-id').val();
		editFirstName= $('#edit-first-name').val();
		editLastName= $('#edit-last-name').val();
		editEmail= $('#edit-email').val();
		editDepartment=  $('#edit-department').val();
		editRole=$('#edit-role').val();
		var subCategory = $("#edit-role").select2('data');
		var selectedSubCategories = [];
		$(subCategory).each(function(i){
			  selectedSubCategories.push(subCategory[i].text);
		});
		var editRole=selectedSubCategories.toString();
		editConsultant=$('#edit-consultant').val();
	     editPassword= $('#edit-password').val();
	     editConfirmPass=$('#edit-confirm-password').val();
	     originalRole=$('#original-role-val').val();
	     var emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
	     editEmail= $('#edit-email').val();
	     confirmedEmail="";
	        if (editEmail && !emailPattern.test(editEmail)) {
	                $("#edit-email-validation").removeClass("hide").text("Invalid email format");
	                submitEdit = false;
	        } else {
	            $("#edit-email-validation").addClass("hide");
	        }
	        originalEmail= $('#original-email-val').val();
	        if (editEmail !== originalEmail) {
	           confirmedEmail=editEmail;
	        }
            if (editPassword || editConfirmPass) {
            if (!editPassword || !editConfirmPass || editPassword !== editConfirmPass) {
              $("#edit-confirm-password-validation").removeClass("hide");
                submitEdit = false;
             } else {
                  $("#edit-confirm-password-validation").addClass("hide");
                 }
             }
            
            if(!editFirstName){
            	 $("#edit-first-name-validation").removeClass("hide");
            	 submitEdit = false;
            }else{
            	$("#edit-first-name-validation").addClass("hide");
            }
            
            if(!editLastName){
            	 $("#edit-last-name-validation").removeClass("hide");
            	 submitEdit = false;
            }else{
            	$("#edit-last-name-validation").addClass("hide");
            }
            
            if(!editDepartment){
            	 $("#edit-department-validation").removeClass("hide");
            	 submitEdit = false;
            }else{
            	$("#edit-department-validation").addClass("hide");
            }
            
            if(!editRole){
            	 $("#edit-role-validation").removeClass("hide");
            	 submitEdit = false;
            }else{
            	$("#edit-role-validation").addClass("hide");
            }
            
            if(!editEmail){
            	 $("#edit-email-validation-blank").removeClass("hide");
            	 submitEdit = false;
            }else{
            	$("#edit-email-validation-blank").addClass("hide");
            }
            
            
            
            if(submitEdit){
			$.ajax({
				type : "POST",
				url : "${editUserDetails}",
				data : {
					"<portlet:namespace/>userId" : userId,
					"<portlet:namespace/>editFirstName" : editFirstName,
					"<portlet:namespace/>editLastName" : editLastName,
					"<portlet:namespace/>editEmail" : confirmedEmail,
					"<portlet:namespace/>editDepartment" : editDepartment,
					"<portlet:namespace/>editRole" : editRole,
					"<portlet:namespace/>editPassword" : editPassword,
					"<portlet:namespace/>editConfirmPass" : editConfirmPass,
					"<portlet:namespace/>originalRole" : originalRole,
					"<portlet:namespace/>editConsultant" : editConsultant,

				},
				async:false,
				success : function(data) {
					var response = data.status;
					if(response=="1"){
						Liferay.Util.openToast({message: "User data updated successfully", type: 'success'});	
						gettingUserList();
						$('#editUserModal').modal('hide');
					}else{
						Liferay.Util.openToast({message: "Email ID already exists", type: 'danger'});
					}
					
				},
				error : function(data) {
				},
			});
		}
}

/* Toggle eye icon */
function togglePasswordVisibility(event) {
  const eyeIcon = event.currentTarget.querySelector("i");
  const passwordInput = event.currentTarget.previousElementSibling;

  if (passwordInput.type === "password") {
    passwordInput.type = "text";
    eyeIcon.classList.remove("fa-eye");
    eyeIcon.classList.add("fa-eye-slash");
  } else {
    passwordInput.type = "password";
    eyeIcon.classList.remove("fa-eye-slash");
    eyeIcon.classList.add("fa-eye");
  }
}

// Attach event listeners to all eye icons dynamically
document.querySelectorAll(".eye-icon").forEach((icon) => {
  icon.addEventListener("click", togglePasswordVisibility);
});
function deleteRow(button, id) {
	deleteUserId = id;
    deleteRowReference = $(button).closest("tr");
    $('#deleteUserModal').modal('show');
}
function deleteUser(){
		if (deleteUserId === null || deleteRowReference === null) return;
       $.ajax({
                 type : "POST",
                 url : "${deleteUser}",
                 data : {
                         "<portlet:namespace/>deleteUserId" : deleteUserId,
                 },
                 async:false,
               success : function(data) {
                         var response = data.status;
                         if(response=="0"){
                                 gettingUserList();
                                 Liferay.Util.openToast({message: "User deleted successfully", type: 'success'});
                         }else{

                                 Liferay.Util.openToast({message: "Error occurred while deleting the user", type: 'danger'});
                         }
                         $('#deleteUserModal').modal('hide');
                },
                 error : function(data) {
                 },
         });
 }
</script>