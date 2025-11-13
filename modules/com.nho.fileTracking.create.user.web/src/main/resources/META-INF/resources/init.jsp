<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/portlet_2_0" prefix="portlet" %>
<%@ taglib uri="http://liferay.com/tld/aui" prefix="aui" %>
<%@ taglib uri="http://liferay.com/tld/portlet" prefix="liferay-portlet" %>
<%@ taglib uri="http://liferay.com/tld/theme" prefix="liferay-theme" %>
<%@ taglib uri="http://liferay.com/tld/ui" prefix="liferay-ui" %>

<liferay-theme:defineObjects />
<portlet:defineObjects />

<!-- Font Awesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.4/css/all.min.css">

<!-- DataTables CSS -->
<link rel="stylesheet" href="https://cdn.datatables.net/2.2.2/css/dataTables.dataTables.css">

<!-- Select2 CSS -->
<link href="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/css/select2.min.css" rel="stylesheet" />

<!-- jQuery (load first) -->
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>

<!-- Bootstrap Bundle (includes Popper, required for modal) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"></script>

<!-- DataTables JS -->
<script src="https://cdn.datatables.net/2.2.2/js/dataTables.js"></script>

<!-- Select2 JS -->
<script src="https://cdn.jsdelivr.net/npm/select2@4.1.0-rc.0/dist/js/select2.min.js"></script>

<style>
/* Custom modal backdrop */
.custom-modal-backdrop {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    background: rgba(10, 31, 68, 0.7);
    backdrop-filter: blur(10px);
    z-index: 1040;
    display: none;
}

.custom-user-modal {
    z-index: 1050;
}

.custom-user-modal .modal-content {
    border-radius: 20px;
    border: 1px solid rgba(255, 255, 255, 0.2);
    box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.25);
    overflow: hidden;
    font-family: 'Inter', sans-serif;
}
.custom-user-modal .select2-selection__choice{
    background: rgba(245, 158, 11, 0.2) !important;
    border: 1px solid rgba(245, 158, 11, 0.3) !important;
    color: #fbbf24 !important;
    border-radius: 6px !important;
    margin: 2px !important;
    font-size: 13px !important;
}

.custom-user-modal .modal-header {
    background: linear-gradient(135deg, #0a1f44 0%, #1e3a8a 100%);
    border-bottom: 1px solid rgba(255, 255, 255, 0.2);
    padding: 25px 30px;
    display: flex;
    align-items: center;
    justify-content: space-between;
}

.custom-user-modal .modal-header .modal-logo {
    height: 45px;
}

.custom-user-modal .modal-header .close {
    background: rgba(255, 255, 255, 0.2);
    border: none;
    border-radius: 10px;
    color: white;
    opacity: 0.8;
    transition: all 0.3s ease;
    padding: 8px;
    width: 40px;
    height: 40px;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: 0;
    font-size: 1.2rem;
}

.custom-user-modal .modal-header .close:hover {
    opacity: 1;
    background: rgba(255, 255, 255, 0.3);
    transform: scale(1.05);
}

.custom-user-modal .modal-body {
    padding: 35px;
    background: transparent;
}

.custom-user-modal .modal-footer {
    border-top: 1px solid rgba(0, 0, 0, 0.1);
    padding: 25px 35px;
    background: rgba(248, 250, 252, 0.8);
    display: flex;
    gap: 15px;
    justify-content: flex-end;
}

/* Form Styles */
.custom-user-modal .modal-body .form-content {
    background: transparent;
}

.custom-user-modal .modal-body .form-fields {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 25px;
    margin-bottom: 25px;
}

.custom-user-modal .modal-body .form-row {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 25px;
}

.custom-user-modal .modal-body .form-group {
    margin-bottom: 0;
}

.custom-user-modal .modal-body label {
    display: block;
    margin-bottom: 10px;
    font-weight: 600;
    color: #1e293b;
    font-size: 15px;
}

.custom-user-modal .modal-body .form-control {
    width: 100%;
    padding: 14px 16px;
    background: white;
    border: 2px solid #e2e8f0;
    border-radius: 12px;
    font-size: 15px;
    color: #1e293b;
    transition: all 0.3s ease;
    font-family: 'Inter', sans-serif;
    height: auto;
    min-height: 52px;
}

.custom-user-modal .modal-body .form-control:focus {
    outline: none;
    border-color: #f59e0b;
    box-shadow: 0 0 0 3px rgba(245, 158, 11, 0.15);
    background: white;
}

.custom-user-modal .modal-body .form-control::placeholder {
    color: #94a3b8;
}

/* Password Box */
.custom-user-modal .modal-body .password-box {
    position: relative;
}

.custom-user-modal .modal-body .eye-icon {
    position: absolute;
    right: 16px;
    top: 50%;
    transform: translateY(-50%);
    color: #64748b;
    cursor: pointer;
    transition: color 0.3s ease;
    background: rgba(255, 255, 255, 0.8);
    padding: 6px;
    border-radius: 6px;
}

.custom-user-modal .modal-body .eye-icon:hover {
    color: #f59e0b;
    background: white;
}

/* Buttons */
.custom-user-modal .btn {
    padding: 14px 28px;
    border: none;
    border-radius: 12px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
    font-family: 'Inter', sans-serif;
    font-size: 15px;
    min-width: 120px;
}

.custom-user-modal .close-btn {
    background: #64748b;
    color: white;
    border: 2px solid #64748b;
}

.custom-user-modal .close-btn:hover {
    background: #475569;
    border-color: #475569;
    transform: translateY(-2px);
    box-shadow: 0 4px 12px rgba(100, 116, 139, 0.3);
}

.custom-user-modal .update-btn {
    background: linear-gradient(135deg, #f59e0b 0%, #fbbf24 100%);
    color: #0a1f44;
    border: 2px solid transparent;
}

.custom-user-modal .update-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(245, 158, 11, 0.4);
}

/* Delete Modal Specific */
.custom-user-modal .delete-modal-content {
    padding: 30px 20px;
    text-align: center;
}

.custom-user-modal .delete-modal-title {
    color: #1e293b;
    margin-bottom: 15px;
    font-size: 1.6rem;
    font-weight: 700;
}

.custom-user-modal .delete-modal-text {
    color: #64748b;
    font-size: 16px;
    line-height: 1.6;
    margin-bottom: 0;
}

/* Error Text */
.custom-user-modal .error-text {
    color: #dc2626;
    font-size: 13px;
    margin-top: 6px;
    display: block;
    font-weight: 500;
}

.custom-user-modal .hide {
    display: none;
}

/* Select2 Styling */
.custom-user-modal .select2-container .select2-selection--multiple {
    border: 2px solid #e2e8f0 !important;
    border-radius: 12px !important;
    min-height: 52px !important;
    padding: 8px !important;
}

.custom-user-modal .select2-container .select2-selection--multiple:focus {
    border-color: #f59e0b !important;
    box-shadow: 0 0 0 3px rgba(245, 158, 11, 0.15) !important;
}

/* Responsive */
@media (max-width: 768px) {
    .custom-user-modal .modal-dialog {
        margin: 1rem;
        max-width: calc(100% - 2rem);
    }
    
    .custom-user-modal .modal-body .form-fields,
    .custom-user-modal .modal-body .form-row {
        grid-template-columns: 1fr;
        gap: 20px;
    }
    
    .custom-user-modal .modal-body {
        padding: 25px;
    }
    
    .custom-user-modal .modal-header, 
    .custom-user-modal .modal-footer {
        padding: 20px 25px;
    }
    
    .custom-user-modal .modal-header .modal-logo {
        height: 35px;
    }
    
    .custom-user-modal .btn {
        padding: 12px 20px;
        min-width: 100px;
    }
}

/* Hide Clay backdrop */
.modal-backdrop {
    display: none !important;
}

body.modal-open {
    overflow: auto !important;
    padding-right: 0 !important;
}
</style>

<!-- Custom Backdrop -->
<div class="custom-modal-backdrop" id="customModalBackdrop"></div>

<!-- Edit User Modal -->
<div class="modal fade custom-user-modal " id="editUserModal" tabindex="-1" aria-labelledby="editUserModalLabel" aria-hidden="true" data-backdrop="false" style="display: none;">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <img src="/documents/d/guest/nho-logo-1-1" alt="NHO Hydrobharat Logo" class="modal-logo"> 
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <form id="editUserForm" class="form-content">
                    <div class="form-fields">
                        <div class="form-group">
                            <label for="edit-first-name">First Name</label>
                            <input type="text" class="form-control" placeholder="First Name" id="edit-first-name" name="edit-first-name" required>
                            <span id="edit-first-name-validation" class="hide error-text">First name cannot be empty</span>
                        </div>
                        <div class="form-group">
                            <label for="edit-last-name">Last Name</label>
                            <input type="text" class="form-control" placeholder="Last Name" id="edit-last-name" name="edit-last-name" required>
                            <span id="edit-last-name-validation" class="hide error-text">Last name cannot be empty</span>
                        </div>
                        <div class="form-group">
                            <label for="edit-email">Email Address</label>
                            <input type="email" class="form-control" placeholder="brooklynSimmons@example.com" id="edit-email" name="edit-email" required>
                            <span id="edit-email-validation" class="hide error-text"></span>
                            <span id="edit-email-validation-blank" class="hide error-text">Email cannot be empty</span>
                        </div>
                        <div class="form-group">
                            <label for="edit-role">Role</label>
                            <select class="form-control select2-edit-role" multiple="multiple" id="edit-role" name="edit-role" required>
                                <option value="admin">Admin</option>
                                <option value="user">User</option>
                                <option value="manager">Manager</option>
                            </select> 
                            <span id="edit-role-validation" class="hide error-text">Role cannot be empty</span>
                        </div>
                        <div class="form-group">
                            <label for="edit-department">Department</label>
                            <select class="form-control select2-edit-department" id="edit-department" name="edit-department" required>
                                <option value="" selected disabled>Select Department</option>
                                <option value="it">IT Department</option>
                                <option value="hr">HR Department</option>
                                <option value="finance">Finance Department</option>
                            </select> 
                            <span id="edit-department-validation" class="hide error-text">Department cannot be empty</span>
                        </div>
                    </div>
                    
                    <div class="form-row">
                        <div class="form-group">
                            <label for="edit-password">Password</label>
                            <div class="password-box">
                                <input type="password" class="form-control" placeholder="Password" id="edit-password" name="edit-password">
                            </div>
                        </div>
                        <div class="form-group">
                            <label for="edit-confirm-password">Confirm Password</label>
                            <div class="password-box">
                                <input type="password" class="form-control" placeholder="Confirm Password" id="edit-confirm-password" name="edit-confirm-password">
                                <span class="eye-icon" id="toggle-password">
                                    <i id="eye-icon" class="fa fa-eye"></i>
                                </span>
                            </div>
                            <span id="edit-confirm-password-validation" class="hide error-text">Passwords do not match</span>
                        </div>
                    </div>
                    
                    <input type="hidden" id="original-role-val" name="original-role-val" />
                    <input type="hidden" id="original-email-val" name="original-email-val" />
                    <input type="hidden" id="edit-user-id" name="edit-user-id" />
                </form>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn close-btn" data-dismiss="modal">Cancel</button>
                <button type="button" class="btn update-btn" onclick="editUser()">Update</button>
            </div>
        </div>
    </div>
</div>

<!-- Delete User Modal -->
<div class="modal fade custom-user-modal" id="deleteUserModal" tabindex="-1" aria-labelledby="deleteUserModalLabel" aria-hidden="true" data-backdrop="false" style="display: none;">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <img src="/documents/d/guest/nho-logo-1-1" alt="NHO Hydrobharat Logo" class="modal-logo">
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <div class="delete-modal-content">
                    <h3 class="delete-modal-title">Confirm Deletion</h3>
                    <p class="delete-modal-text">Are you sure you want to delete this user? This action cannot be undone.</p>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn close-btn" data-dismiss="modal">Cancel</button>
                <button type="button" class="btn update-btn" onclick="deleteUser()">Delete</button>
            </div>
        </div>
    </div>
</div>

<script>
$(document).ready(function() {
    // Show custom backdrop when modal opens
    $('body').on('show.bs.modal', '.custom-user-modal', function () {
        $('#customModalBackdrop').fadeIn(300);
        $('.modal-backdrop').remove();
        $('body').removeClass('modal-open');
    });
    
    // Hide custom backdrop when modal closes
    $('body').on('hide.bs.modal', '.custom-user-modal', function () {
        $('#customModalBackdrop').fadeOut(300);
        $('.modal-backdrop').remove();
        $('body').removeClass('modal-open');
    });

    // Close modal when clicking on backdrop
    $('#customModalBackdrop').click(function() {
        $('.custom-user-modal').modal('hide');
    });

    // Modal hide functionality
    $(".close-btn").click(function () {
        $("#editUserModal").modal("hide");
        $("#deleteUserModal").modal("hide");
    });

});
</script>