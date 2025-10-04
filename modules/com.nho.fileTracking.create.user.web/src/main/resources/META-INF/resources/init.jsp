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
.modal-content {
    border-radius: 16px;
    border: none;
    box-shadow: 0 20px 60px rgba(0, 102, 204, 0.15);
    overflow: hidden;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

.modal-header {
    background: linear-gradient(135deg, #1a4f72 0%, #2c6da3 100%);
    border-bottom: none;
    padding: 20px 30px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    position: relative;
    min-height: 80px;
}

.modal-header::after {
    content: '';
    position: absolute;
    bottom: 0;
    left: 0;
    right: 0;
    height: 1px;
    background: linear-gradient(to right, transparent, rgba(255,255,255,0.2), transparent);
}

.modal-header .modal-logo {
    height: 55px;
}

.modal-header .close {
    background: rgba(255, 255, 255, 0.15);
    border: none;
    color: white;
    opacity: 0.8;
    transition: all 0.3s ease;
    padding: 0;
    width: 36px;
    height: 36px;
    display: flex;
    align-items: center;
    justify-content: center;
    border-radius: 50%;
    margin: 0;
    position: static;
}

.modal-header .close:hover {
    opacity: 1;
    background: rgba(255, 255, 255, 0.25);
    transform: scale(1.05);
}

.modal-body {
    padding: 30px;
    background-color: #f8fafc;
}

.modal-footer {
    border-top: 1px solid #e2e8f0;
    padding: 20px 30px;
    background-color: white;
    display: flex;
    gap: 12px;
}

/* Form Styles */
.form-content {
    width: 100%;
}

.form-group {
    margin-bottom: 20px;
}

.form-group label {
    display: block;
    margin-bottom: 6px;
    font-weight: 600;
    color: #2d3748;
    font-size: 14px;
}

.form-control {
    width: 100%;
    padding: 10px 12px;
    border: 1px solid #cbd5e0;
    border-radius: 6px;
    font-size: 14px;
    transition: all 0.2s;
    background-color: white;
    box-sizing: border-box;
}

.form-control:focus {
    border-color: #4299e1;
    box-shadow: 0 0 0 3px rgba(66, 153, 225, 0.15);
    outline: none;
}

.password-box {
    position: relative;
}

.eye-icon {
    position: absolute;
    right: 12px;
    top: 50%;
    transform: translateY(-50%);
    cursor: pointer;
    color: #718096;
    transition: color 0.2s;
    z-index: 10;
}

.eye-icon:hover {
    color: #2d3748;
}

/* Button Styles */
.btn {
    padding: 10px 24px;
    border-radius: 6px;
    font-weight: 600;
    font-size: 14px;
    transition: all 0.2s;
    border: none;
    cursor: pointer;
}

.close-btn {
    background-color: #e2e8f0;
    color: #4a5568;
}

.close-btn:hover {
    background-color: #cbd5e0;
    color: #2d3748;
}

.update-btn {
    background: linear-gradient(135deg, #1a4f72 0%, #2c6da3 100%);
    color: white;
    box-shadow: 0 2px 4px rgba(26, 79, 114, 0.2);
}

.update-btn:hover {
    background: linear-gradient(135deg, #164466 0%, #255c8a 100%);
    box-shadow: 0 4px 6px rgba(26, 79, 114, 0.3);
    color:#fff;
}

/* Select2 Customization - Fixed */

/* .select2-container--default .select2-selection--multiple,
.select2-container--default .select2-selection--single {
    border: 1px solid #cbd5e0 !important;
    border-radius: 6px !important;
    min-height: 42px !important;
    padding: 4px 8px !important;
} */

.select2-container--default .select2-selection--multiple .select2-selection__choice {
    background-color: #e2e8f0 !important;
    border: 1px solid #cbd5e0 !important;
    border-radius: 4px !important;
    color: #2d3748 !important;
    padding: 2px 8px !important;
    margin: 2px !important;
}

.select2-container--default .select2-selection--multiple .select2-selection__choice__remove {
    color: #718096 !important;
    margin-right: 4px !important;
    position:unset;
}

.select2-container--default .select2-selection--multiple .select2-selection__choice__remove:hover {
    color: #e53e3e !important;
    background: none !important;
}

.select2-container--default.select2-container--focus .select2-selection--multiple,
.select2-container--default.select2-container--focus .select2-selection--single {
    border-color: #4299e1 !important;
    box-shadow: 0 0 0 3px rgba(66, 153, 225, 0.15) !important;
    outline: none !important;
}

.select2-dropdown {
    border: 1px solid #cbd5e0 !important;
    border-radius: 6px !important;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1) !important;
    z-index: 10050 !important;
}

/* Error Styles */
.error-text {
    color: #e53e3e;
    font-size: 12px;
    margin-top: 4px;
    display: block;
}

.hide {
    display: none;
}

.form-fields {
    display: grid;
    grid-template-columns: 1fr 1fr 1fr;
    gap: 16px;
    margin-bottom: 16px;
}

.form-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 16px;
}

.delete-modal-content {
    padding: 30px 20px;
}

.delete-modal-title {
    color: #2d3748;
    margin-bottom: 12px;
    font-size: 20px;
    font-weight: 600;
}

.delete-modal-text {
    color: #718096;
    font-size: 14px;
    line-height: 1.5;
    margin-bottom: 0;
}

/* Responsive Adjustments */
@media (max-width: 768px) {
    .form-fields {
        grid-template-columns: 1fr;
    }
    
    .form-row {
        grid-template-columns: 1fr;
    }
    
    .modal-body {
        padding: 20px;
    }
    
    .modal-header, .modal-footer {
        padding: 15px 20px;
    }
    
    .modal-header .modal-logo {
        height: 32px;
    }
}

/* Animation for modal appearance */
@keyframes modalFadeIn {
    from {
        opacity: 0;
        transform: translateY(-20px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

.modal.fade.show .modal-content {
    animation: modalFadeIn 0.3s ease-out;
}
</style>

<!-- Edit User Modal -->
<div class="modal fade" id="editUserModal" tabindex="-1" aria-labelledby="editUserModalLabel" aria-hidden="true" style="display: none;">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <img src="/documents/d/guest/nho-logo-1" alt="NHO Hydrobharat Logo" class="modal-logo"> 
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
                <button type="button" class="btn close-btn hidePopup" data-dismiss="modal">Cancel</button>
                <button type="button" class="btn update-btn" onclick="editUser()">Update</button>
            </div>
        </div>
    </div>
</div>

<!-- Delete User Modal -->
<div class="modal fade" id="deleteUserModal" tabindex="-1" aria-labelledby="deleteUserModalLabel" aria-hidden="true" style="display: none;">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <img src="/documents/d/guest/nho-logo-1" alt="NHO Hydrobharat Logo" class="modal-logo">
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
                <button type="button" class="btn close-btn hidePopup" data-dismiss="modal">Cancel</button>
                <button type="button" class="btn update-btn hidePopup" onclick="deleteUser()">Delete</button>
            </div>
        </div>
    </div>
</div>

<script>
$(document).ready(function() {
    // Initialize Select2 with proper configuration
    $('.select2-edit-role').select2({
        width: '100%',
        placeholder: "Select roles",
        allowClear: false,
        dropdownParent: $('#editUserModal'),
        closeOnSelect: false
    });
    
    $('.select2-edit-department').select2({
        width: '100%',
        placeholder: "Select department",
        allowClear: false,
        dropdownParent: $('#editUserModal')
    });
    
    // Modal hide functionality
    $(".hidePopup").click(function () {
        $("#editUserModal").modal("hide");
        $("#deleteUserModal").modal("hide");
    });
    
</script>