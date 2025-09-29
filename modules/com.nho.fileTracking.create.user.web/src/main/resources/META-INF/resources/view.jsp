<%@ include file="/init.jsp" %>
<portlet:resourceURL var="settingCaptachaChallangeUrl" id="setting/captacha/challange/url"></portlet:resourceURL>
<portlet:resourceURL var="challengeVerificationUrl" id="/challenge/verification/url"></portlet:resourceURL>
<portlet:resourceURL var="userDataInfo" id="/user/Data/Info"></portlet:resourceURL>
<portlet:resourceURL var="fetchingLiferayRole" id="/fetching/liferay/role"></portlet:resourceURL>
<portlet:resourceURL var="fetchingDepartments" id="/fetching/departments"></portlet:resourceURL>
<portlet:resourceURL var="gettingUserList" id="/getting/user/list"></portlet:resourceURL>
<portlet:resourceURL var="editUserDetails" id="/edit/user/details"></portlet:resourceURL>
<portlet:resourceURL var="deleteUser" id="/delete/user"></portlet:resourceURL>

<script src="https://cdn.datatables.net/2.2.2/js/dataTables.js"></script>
<section class="user-management">
	<div class="form-content">
		<div class="container-fluid">
			<div class="row">
				<div class="col-md-4">
					<div class="form-group">
						<label for="first-name">First Name</label> 
						<input type="text" class="form-control" placeholder="Name" id="first-name" name="first-name" placebolder="Name" required>
						<span id="first-name-validation" class="hide error-text">Please enter your first name</span>
					</div>
				</div>
				<div class="col-md-4">
					<div class="form-group">
						<label for="last-name">Last Name</label> 
						<input type="text" class="form-control" placeholder="Name" id="last-name" name="last-name" required>
						<span id="last-name-validation" class="hide error-text">Please enter your last name</span>
					</div>
				</div>
				<div class="col-md-4">
					<div class="form-group pr-0">
						<label for="product-name">Email Address</label>
						<input type="text" class="form-control" placeholder="brooklynSimmons@example.com" id="email" name="email" required> 
						<span id="email-validation" class="hide error-text"></span>
					</div>
				</div>
				<div class="col-md-4">
					<div class="form-group">
						<label for="role">Role</label> 
						<div class="select-wrapper">
							<select class="form-control select2"
							multiple="multiple"  id="role" name="role" required>
							</select> 
						</div>
						<!-- <span id="role-validation" class="hide error-text">Please select a role</span> -->
					</div>
				</div>
				<div class="col-md-4">
					<div class="form-group">
						<label for="product-name">Department</label>
						<div class="select-wrapper">
							<select class="form-control select2"
								id="department" name="department" required>
								<option selected disabled>Select Department</option>
							</select> 
						</div>
					<span id="department-validation" class="hide error-text">Please enter your department</span>
						<!-- <label for="product-name">Department</label>
						<input type="text" class="form-control" placeholder="Department" id="department" name="department"
							required> -->
						
					</div>
				</div>
				<div class="col-md-4">
					<div class="form-group">
						<label for="password">Password</label> 
						<div class="password-box">
							<input type="password" class="form-control" placeholder="Password" id="password" name="password" required>
							<!-- <span class="eye-icon" id="toggle-password">
        						<i id="eye-icon" class="fa fa-eye"></i>
     					 	</span> -->
						</div>
						<span id="password-validation" class="hide error-text">Please enter your password</span>
					</div>
				</div>
				<div class="col-md-4">
					<div class="form-group">
						<label for="confirm-password">Confirm Password</label> 
						<div class="password-box">
							<input type="password" class="form-control" placeholder="Confirm Password" id="confirm-password" name="confirm-password" required>
							<span class="eye-icon" id="toggle-password">
        						<i id="eye-icon" class="fa fa-eye"></i>
     					 	</span>
						</div>
						<span id="confirm-password-validation" class="hide error-text">Passwords do not match</span>
					</div>
				</div>
				<!-- <div class="col-md-4"></div> -->
				<div class="col-md-4">
					<div class="form-group pr-0">
						<label for="captchaImage">Captcha</label>
						<div class="captcha-images">
							<img id="captchaImage" alt="captcha"
								src="/documents/d/asset-library-42997/refresh"
								class="captcha-img"> <img
								src="/documents/d/asset-library-42997/refresh" alt="refresh"
								class="refresh" id="refresh-captcha-btn">
						</div>
					</div>
				</div>
				<div class="col-md-4">
					<div class="form-group">
						<label for="">Enter Captcha</label>
						<input class="form-control" type="text" placeholder="Captcha" name="captcha-solved-text"
									id="captcha-solved-text">
						<span id="captcha-message" class="hide error-text">Please
							enter valid captcha</span> <span id="captcha-success-message"
							class="hide success-text">Verified successfully</span>
					</div>
				</div>
	            <div class="col-md-4">
					<div class="form-group  mt-2 pt-2 pr-0">
						<button class="submit-btn" id="submit-btn"
						onclick="validatingCaptcha()">Submit</button>
					</div>
				</div>
			</div>
			<div class="user-table data-table-box">
				<table id="user-list-table" class="dt-table display"
					style="width: 100%">
					<thead>
						<tr>
							<th>Sr. No.</th>
							<th>Name</th>
							<th>Email</th>
							<th>Roles</th>
							<th>Department</th>
							<th>Type of Consultant</th>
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
	</div>
</section>
<script>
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
				captchaFlag = true;
				fieldValidation();
				$("#captcha-message").addClass("hide");
				$("#captcha-success-message").removeClass("hide");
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
		data : {
			"<portlet:namespace/>role" : "role",
		},
		async : false,
		success : function(data) {
			var response = data.APP_DATA;
			if (type == "edit") {
				$("#edit-role").empty();
				$.each(response, function(index, entry) {
					var option = '<option value="' + entry.roles + '">' + entry.roles + '</option>';
					$("#edit-role").append(option);
				});
			} else {
				$("#role").empty();
				$.each(response, function(index, entry) {
					var option = '<option value="' + entry.roles + '">' + entry.roles + '</option>';
					$("#role").append(option);
				});
			}
			$('#role').select2({
				allowClear: true
			});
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
		data : {
			"<portlet:namespace/>trigger" : "departmentFetchingInitiated",
		},
		async : false,
		success : function(data) {
			var response = data.APP_DATA;
			if(type=="edit"){
				$("#edit-department").empty();
				$.each(response, function(index, entry) {
					var option = '<option value="' + entry.department + '">'
							+ entry.department + '</option>';
					$("#edit-department").append(option);
				});
			}else{
				$("#department").empty();
				$("#department").append('<option value="" selected>Select Departments</option>'); // Add default option
				$.each(response, function(index, entry) {
					var option = '<option value="' + entry.department + '">'
							+ entry.department + '</option>';
					$("#department").append(option);
				});
			}
			
		},
		error : function(data) {
			console.error("Error fetching roles", data);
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
	if (!role) {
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
		    table.clear(); // Clear previous data from DataTable
		    var counter = 1;
		    var reversedArray = response.reverse();

		    $.each(reversedArray, function (index, user) {
		    	let roles = "";
		    	if (Array.isArray(user.role)) {
		    		  roles = user.role
		    		    .filter(r => r.name !== "User" && r.name !== "User Portal Viewer"&& r.name !== "Site Content Reviewer")
		    		    .map(r => r.name)
		    		    .join(", ");
		    		}

		        // Add row to DataTable
		      /*   if (roles.includes("Site Content Reviewer")) {
				  roles = roles.replace("Site Content Reviewer", "Gaur User");
				} */
		        /* if (roles.includes("Gaur Employee")) {
		        	  roles = roles.replace(",Gaur Employee", "").trim();
				}
 */
		        var rowNode = table.row.add([
		            counter,
		            user.name,
		            user.email,
		            roles,
		            user.department || "Not Available",
		            user.conTypeVal || "Not Available",
		            '<div class="dt-actions">' +
                    '<button class="dt-action-btn edit" onclick="editRow(this, ' + user.userId + ')"><i class="fas fa-edit"></i></button>' +
                    '<button class="dt-action-btn delete" onclick="deleteRow(this, ' + user.userId + ')"><i class="fas fa-trash"></i></button>' +
                    '</div>'
		        ]).draw(false).node(); // Get row reference

		        // Append hidden input to the row (without affecting table columns)
		        $(rowNode).append('<input type="hidden" id="con-val-' + user.userId + '" value="' + (user.conTypeVal || '') + '">');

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
    var department = row.find("td:eq(4)").text().trim();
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
    var roleArray = role.split(',').map(item => item.trim());
    $('#edit-role').val(roleArray).trigger('change');
    $('#editUserModal').on('shown.bs.modal', function () {
        $('#edit-role').select2({
            dropdownParent: $('#editUserModal')
        });
    });
}
function editUser(){
	debugger;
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
