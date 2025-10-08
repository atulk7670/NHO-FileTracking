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
.top-image-intro {
    display: flex;
    flex-direction: column;
    gap: 20px;
    align-items: center;
    margin-bottom: 30px;
}


.heading-top h2 {
    font-size: 32px;
    font-weight: 700;
    color: #2c5aa0;
    text-align: center;
    margin: 0;
    position: relative;
    padding-bottom: 15px;
}

.user-management {
    max-width: 1366px;
    margin: 0 auto;
    padding: 20px;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    color: #333;
    min-height: 100vh;
}

.user-management .form-content {
    background: #fff;
    border-radius: 16px;
    box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
    padding: 32px;
    margin-bottom: 32px;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.user-management .form-content:hover {
    box-shadow: 0 12px 40px rgba(0, 0, 0, 0.12);
    transform: translateY(-2px);
}

.user-management .form-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(330px, 1fr));
    gap: 30px;
    margin-bottom: 50px;
}

.user-management .form-group {
    margin-bottom: 0;
    position: relative;
}

.user-management .form-label {
    display: block;
    margin-bottom: 10px;
    font-weight: 600;
    color: #1a4f72;
    font-size: 16px;
    transition: color 0.3s ease;
}

.user-management .form-control {
    width: 100%;
    border: 2px solid #e2e8f0;
    border-radius: 10px;
    font-size: 16px;
    transition: all 0.3s ease;
    background-color: #fff;
    box-sizing: border-box;
    min-height: 52px;
    padding: 12px 16px;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.04);
}

.user-management .form-control:focus {
    outline: none;
    border-color: #2c5aa0;
    box-shadow: 0 0 0 3px rgba(44, 90, 160, 0.15);
    transform: translateY(-1px);
}

.user-management .password-box {
    position: relative;
}
.user-management .eye-icon {
    position: absolute;
    right: 16px;
    top: 50%;
    transform: translateY(-50%);
    cursor: pointer;
    color: #64748b;
    transition: color 0.2s ease;
    background: rgba(255, 255, 255, 0.8);
    padding: 4px;
    border-radius: 4px;
}

.user-management .eye-icon:hover {
    color: #1a4f72;
    background: rgba(255, 255, 255, 0.9);
}

.user-management .select-wrapper {
    position: relative;
}

.user-management .select2-container--default .select2-selection--multiple,
.user-management .select2-container--default .select2-selection--single {
    border: 2px solid #e2e8f0;
    border-radius: 10px;
    padding: 12px 16px;
    min-height: 52px;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.04);
    transition: all 0.3s ease;
}

.user-management .select2-container--default .select2-selection--multiple:focus,
.user-management .select2-container--default .select2-selection--single:focus {
    border-color: #2c5aa0;
    box-shadow: 0 0 0 3px rgba(44, 90, 160, 0.15);
}

.user-management .select2-container--default .select2-selection--multiple .select2-selection__choice,
.user-management .select2-container--default .select2-selection--single .select2-selection__rendered {
    color: #333;
}

.user-management .captcha-container {
    display: flex;
    align-items: center;
    gap: 16px;
}

.user-management .captcha-images {
    display: flex;
    align-items: center;
    gap: 12px;
}

.user-management .captcha-img {
    height: 52px;
    border-radius: 8px;
    border: 2px solid #e2e8f0;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.08);
}

.user-management .refresh {
    cursor: pointer;
    height: 28px;
    transition: transform 0.5s ease;
    padding: 4px;
    border-radius: 6px;
    background: rgba(255, 255, 255, 0.8);
}

.user-management .refresh:hover {
    transform: rotate(180deg);
    background: rgba(255, 255, 255, 0.9);
}

.user-management .submit-btn {
    background: linear-gradient(135deg, #2c5aa0, #1a4f72);
    color: white;
    border: none;
    border-radius: 10px;
    padding: 16px 24px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    margin-top: 8px;
    width: 100%;
    font-size: 16px;
    letter-spacing: 0.5px;
    box-shadow: 0 4px 12px rgba(44, 90, 160, 0.25);
    position: relative;
    overflow: hidden;
}

.user-management .submit-btn:before {
    content: '';
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
    transition: 0.5s;
}

.user-management .submit-btn:hover {
    background: linear-gradient(135deg, #1e3d6f, #2c5aa0);
    transform: translateY(-3px);
    box-shadow: 0 8px 20px rgba(44, 90, 160, 0.35);
}

.user-management .submit-btn:hover:before {
    left: 100%;
}

.user-management .submit-btn:active {
    transform: translateY(-1px);
}

.user-management .submit-btn:disabled {
    background: #9ca3af;
    cursor: not-allowed;
    transform: none;
    box-shadow: none;
}

.user-management .error-text {
    color: #dc2626;
    font-size: 13px;
    margin-top: 6px;
    display: block;
    font-weight: 500;
}

.user-management .success-text {
    color: #059669;
    font-size: 13px;
    margin-top: 6px;
    display: block;
    font-weight: 500;
}

.user-management .hide {
    display: none;
}

.user-management .user-table {
     background: #fff;
  border: 1px solid #dee2e6;
  border-radius: 10px;
  box-shadow: 0 6px 20px rgba(0, 0, 0, 0.08);
  padding: 12px;
  overflow: hidden;
}

.user-management .user-table:hover {
    box-shadow: 0 12px 40px rgba(0, 0, 0, 0.12);
    transform: translateY(-2px);
}

.user-management .dataTables_wrapper {
    background: #fff;
    border: 1px solid #dee2e6;
    border-radius: 10px;
    box-shadow: 0 6px 20px rgba(0, 0, 0, 0.08);
    padding: 16px;
    overflow: hidden;
}

/* Table styling */
.user-management .dt-table {
    width: 100% !important;
    border-collapse: collapse;
}

.user-management .dt-table thead th {
    background: #1a4f72;
    color: white;
    font-weight: 600;
    padding: 18px 16px;
    border: none;
    font-size: 15px;
    position: relative;
    overflow: hidden;
    text-align:left;
}

.user-management .dt-table thead th:after {
    content: '';
    position: absolute;
    bottom: 0;
    left: 0;
    width: 100%;
    height: 2px;
    background: rgba(255, 255, 255, 0.3);
}

.user-management .dt-table tbody td {
     padding: 12px;
  border-bottom: 1px solid #e9ecef;
  vertical-align: middle;
  font-size: 13.5px;
  text-align: left;
}

.user-management .dt-table tbody tr {
    transition: all 0.25s ease;
}

.user-management .dt-table tbody tr:hover {
    background-color: #f8fafc;
    transform: translateY(-2px);
    box-shadow: 0 4px 10px rgba(0, 0, 0, 0.06);
}
.dt-container .dt-paging .dt-paging-button.current{
 border-radius: 10px;
}


/* Actions */
.user-management .dt-actions {
    display: flex;
    gap: 8px;
}

.user-management .dt-action-btn {
    background: none;
    border: none;
    cursor: pointer;
    padding: 8px;
    border-radius: 8px;
    transition: all 0.2s ease;
    color: #64748b;
    display: flex;
    align-items: center;
    justify-content: center;
    width: 36px;
    height: 36px;
}

.user-management .dt-action-btn:hover {
    background: #e9eff6;
    color: #1a4f72;
}


.user-management .dt-action-btn.edit:hover {
    background: #dbeafe;
    color: #2563eb;
    transform: translateY(-2px);
}

.user-management .dt-action-btn.delete:hover {
    background: #fee2e2;
    color: #dc2626;
    transform: translateY(-2px);
}
.btn-primary {
    background: linear-gradient(135deg, #2c5aa0, #1a4f72);
    border: none;
    border-radius: 10px;
    padding: 12px 24px;
    font-weight: 600;
    transition: all 0.3s ease;
    box-shadow: 0 4px 12px rgba(44, 90, 160, 0.25);
}

.btn-primary:hover {
    background: linear-gradient(135deg, #1e3d6f, #2c5aa0);
    transform: translateY(-2px);
    box-shadow: 0 6px 16px rgba(44, 90, 160, 0.35);
}

.btn-secondary {
    background: #64748b;
    border: none;
    border-radius: 10px;
    padding: 12px 24px;
    font-weight: 600;
    transition: all 0.3s ease;
}

.btn-secondary:hover {
    background: #475569;
    transform: translateY(-2px);
}

.btn-danger {
    background: linear-gradient(135deg, #dc2626, #b91c1c);
    border: none;
    border-radius: 10px;
    padding: 12px 24px;
    font-weight: 600;
    transition: all 0.3s ease;
    box-shadow: 0 4px 12px rgba(220, 38, 38, 0.25);
}

.btn-danger:hover {
    background: linear-gradient(135deg, #b91c1c, #991b1b);
    transform: translateY(-2px);
    box-shadow: 0 6px 16px rgba(220, 38, 38, 0.35);
}

/* Responsive adjustments */
@media (max-width: 768px) {
    .user-management .form-grid {
        grid-template-columns: 1fr;
    }
    
    .user-management {
        padding: 12px;
    }
    
    .user-management .form-content {
        padding: 20px;
    }
    
    .user-management .dt-table thead th,
    .user-management .dt-table tbody td {
        padding: 12px 8px;
    }
    
    .heading-top h2 {
        font-size: 26px;
    }
}

/* Custom scrollbar for table */
.user-management .user-table::-webkit-scrollbar {
    height: 8px;
}

.user-management .user-table::-webkit-scrollbar-track {
    background: #f1f5f9;
    border-radius: 4px;
}

.user-management .user-table::-webkit-scrollbar-thumb {
    background: #cbd5e1;
    border-radius: 4px;
}

.user-management .user-table::-webkit-scrollbar-thumb:hover {
    background: #94a3b8;
}
</style>

<section class="user-management">
    <div class="form-content">
        <div class="top-image-intro">
            <div class="heading-top">
                <h2>User Management</h2>
            </div>
        </div>
        <div class="form-grid">
            <div class="form-group">
                <label class="form-label" for="first-name">First Name</label>
                <input type="text" class="form-control" placeholder="Enter first name" id="first-name" name="first-name" required>
                <span id="first-name-validation" class="hide error-text">Please enter your first name</span>
            </div>
            
            <div class="form-group">
                <label class="form-label" for="last-name">Last Name</label>
                <input type="text" class="form-control" placeholder="Enter last name" id="last-name" name="last-name" required>
                <span id="last-name-validation" class="hide error-text">Please enter your last name</span>
            </div>
            
            <div class="form-group">
                <label class="form-label" for="email">Email Address</label>
                <input type="text" class="form-control" placeholder="brooklynSimmons@example.com" id="email" name="email" required>
                <span id="email-validation" class="hide error-text"></span>
            </div>
            
            <div class="form-group">
                <label class="form-label" for="role">Role</label>
                <div class="select-wrapper">
                    <select class="form-control select2" multiple="multiple" id="role" name="role" required></select>
                </div>
                  <span id="role-validation" class="hide error-text">Please select a role</span>
            </div>
            
            <div class="form-group">
                <label class="form-label" for="department">Department</label>
                <div class="select-wrapper">
                    <select class="form-control select2" id="department" name="department" required>
                        <option selected disabled>Select Department</option>
                    </select>
                </div>
                <span id="department-validation" class="hide error-text">Please enter your department</span>
            </div>
            
            <div class="form-group">
                <label class="form-label" for="password">Password</label>
                <div class="password-box">
                    <input type="password" class="form-control" placeholder="Password" id="password" name="password" required>
                </div>
                <span id="password-validation" class="hide error-text">Please enter your password</span>
            </div>
            
            <div class="form-group">
                <label class="form-label" for="confirm-password">Confirm Password</label>
                <div class="password-box">
                    <input type="password" class="form-control" placeholder="Confirm Password" id="confirm-password" name="confirm-password" required>
                    <span class="eye-icon" id="toggle-password">
                        <i id="eye-icon" class="fa fa-eye"></i>
                    </span>
                </div>
                <span id="confirm-password-validation" class="hide error-text">Passwords do not match</span>
            </div>
            
            <div class="form-group">
                <label class="form-label">Captcha</label>
                <div class="captcha-container">
                    <div class="captcha-images">
                        <img id="captchaImage" alt="captcha" src="/documents/d/asset-library-42997/refresh" class="captcha-img">
                        <img src="/documents/d/guest/synchronization-arrows-couple_45888-1" alt="refresh" class="refresh" id="refresh-captcha-btn">
                    </div>
                    <div style="flex: 1;">
                        <input class="form-control" type="text" placeholder="Enter Captcha" name="captcha-solved-text" id="captcha-solved-text">
                        <span id="captcha-message" class="hide error-text">Please enter valid captcha</span>
                        <span id="captcha-success-message" class="hide success-text">Verified successfully</span>
                    </div>
                </div>
            </div>
            
            <div class="form-group" style="display: flex; align-items: flex-end;">
                <button class="submit-btn" id="submit-btn" onclick="validatingCaptcha()">Add User</button>
            </div>
        </div>
        
        <div class="user-table data-table-box">
            <table id="user-list-table" class="dt-table display" style="width: 100%">
                <thead>
                    <tr>
                        <th>Sr. No.</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Roles</th>
                        <th>Department</th>
                        <th>Actions</th>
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