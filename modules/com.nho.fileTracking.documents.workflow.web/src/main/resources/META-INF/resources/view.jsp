<%@ include file="/init.jsp" %>
<%@ include file="/js/common-js.jsp"%>
<%@ include file="/allFile.jsp"%>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link href="https://cdn.quilljs.com/1.3.6/quill.snow.css" rel="stylesheet">
<!-- DataTables CSS -->
<link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css">
<link rel="stylesheet" href="https://cdn.datatables.net/responsive/2.5.0/css/responsive.bootstrap5.min.css">
    
<% if(friendlyURL=="file-detail") { %>

    <style>
        body {
            background-color: #f8f9fa;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

    .files-section {
        padding: 20px;
        background: linear-gradient(135deg, #ffffff 0%, #f8f9ff 100%);
        border-radius: 16px;
        box-shadow: 0 4px 20px rgba(29, 0, 147, 0.08);
        margin-bottom: 25px;
        border: 1px solid #f0ebff;
        position: relative;
        overflow: hidden;
    }

    .files-section .files-heading {
        font-size: 22px;
        font-weight: 700;
        color: #1d0093;
        margin: 0;
        padding: 8px 0;
        position: relative;
        display: inline-block;
    }

    .files-section .files-heading::after {
        content: '';
        position: absolute;
        bottom: 0;
        left: 0;
        width: 60px;
        height: 3px;
        background: #ffba00;
        border-radius: 2px;
    }

    .files-section .status-dropdown-container {
        position: relative;
        max-width: 200px;
    }

    .files-section .status-dropdown {
        border: 2px solid #e3ddff;
        color: #1d0093;
        font-weight: 600;
        border-radius: 12px;
        padding: 10px 40px 10px 16px;
        background: linear-gradient(135deg, #ffffff 0%, #faf9ff 100%);
        transition: all 0.3s ease;
        box-shadow: 0 2px 8px rgba(29, 0, 147, 0.08);
        appearance: none;
        -webkit-appearance: none;
        -moz-appearance: none;
        width: 100%;
        cursor: pointer;
        font-size: 14px;
        height: 44px;
    }

    .files-section .status-dropdown:focus {
        border-color: #1d0093;
        box-shadow: 0 0 0 3px rgba(29, 0, 147, 0.1);
        background: #ffffff;
        outline: none;
    }

    .files-section .status-dropdown option {
        font-weight: 500;
        padding: 8px;
        background: white;
        color: #1d0093;
    }

    .files-section .dropdown-arrow {
        position: absolute;
        right: 16px;
        top: 50%;
        transform: translateY(-50%);
        color: #1d0093;
        pointer-events: none;
        font-size: 12px;
        transition: transform 0.3s ease;
    }

    .files-section .status-dropdown:focus + .dropdown-arrow {
        transform: translateY(-50%) rotate(180deg);
    }

    .files-section .btn-download {
        background: linear-gradient(135deg, #ffba00 0%, #ffcc00 100%);
        color: #000;
        font-weight: 700;
        border: none;
        border-radius: 12px;
        padding: 10px 20px;
        transition: all 0.3s ease;
        box-shadow: 0 2px 8px rgba(255, 186, 0, 0.3);
        position: relative;
        overflow: hidden;
        font-size: 14px;
        height: 44px;
        max-width: 150px;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
    }

    .files-section .btn-download::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.4), transparent);
        transition: left 0.5s;
    }

    .files-section .btn-download:hover {
        background: linear-gradient(135deg, #e6a800 0%, #ffc400 100%);
        transform: translateY(-2px);
        box-shadow: 0 4px 15px rgba(255, 186, 0, 0.4);
    }

    .files-section .btn-download:hover::before {
        left: 100%;
    }

    .files-section .btn-download i {
        font-size: 14px;
    }
    .file-action-buttons {
    display: flex;
    align-items: center;
    gap: 12px;
}
.error-text{
color:red;
}

.df-btn {
    height: 44px;
    padding: 10px 20px;
    border-radius: 12px;
    border: none;
    font-weight: 700;
    font-size: 14px;
    display: flex;
    align-items: center;
    gap: 8px;
    cursor: pointer;
    box-shadow: 0 2px 8px rgba(0,0,0,0.10);
    transition: all 0.3s ease;
    background: linear-gradient(135deg, #ffffff 0%, #faf9ff 100%);
    color: #1d0093;
}

.df-btn:hover {
    transform: translateY(-2px);
    box-shadow: 0 4px 15px rgba(0,0,0,0.15);
}

.df-approve {
    background: linear-gradient(135deg, #c6ffce 0%, #a4f7b0 100%);
    color: #036c21;
}

.df-approve:hover {
    background: linear-gradient(135deg, #b4ffc0 0%, #91f3a1 100%);
}

.df-reject {
    background: linear-gradient(135deg, #ffd8d8 0%, #ffbaba 100%);
    color: #b80000;
}

.df-reject:hover {
    background: linear-gradient(135deg, #ffc6c6 0%, #ffadad 100%);
}

.df-assign {
    background: linear-gradient(135deg, #dce9ff 0%, #c8dbff 100%);
    color: #0048b4;
}

.df-assign:hover {
    background: linear-gradient(135deg, #cddfff 0%, #b7d0ff 100%);
}

.df-btn i {
    font-size: 14px;
}
    

    /* Status badge styles */
    .status-badge {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        padding: 4px 12px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: 600;
    }

    .status-in-progress {
        background: #e3ddff;
        color: #1d0093;
    }

    .status-completed {
        background: #d1ecf1;
        color: #0c5460;
    }

    .status-archived {
        background: #e2e3e5;
        color: #383d41;
    }

    /* Action buttons container */
    .action-buttons {
        display: flex;
        align-items: center;
        gap: 15px;
        justify-content: flex-end;
    }

    /* Responsive adjustments */
    @media (max-width: 768px) {
        .files-section {
            padding: 15px;
        }
        
        .files-section .files-heading {
            font-size: 20px;
            text-align: center;
            margin-bottom: 15px;
        }
        
        .files-section .files-heading::after {
            left: 50%;
            transform: translateX(-50%);
        }
        
        .action-buttons {
            justify-content: center;
            gap: 10px;
        }
        
        .files-section .status-dropdown-container {
            max-width: 180px;
        }
        
        .files-section .btn-download {
            max-width: 140px;
        }
    }

    @media (max-width: 576px) {
        .files-section .files-heading {
            font-size: 18px;
        }
        
        .action-buttons {
            flex-direction: column;
            width: 100%;
            gap: 8px;
        }
        
        .files-section .status-dropdown-container,
        .files-section .btn-download {
            max-width: 100%;
            width: 100%;
        }
        
        .files-section .status-dropdown,
        .files-section .btn-download {
            padding: 12px 16px;
            height: 48px;
            font-size: 14px;
        }
    }

        .files-section-accordion .accordion-button {
            background: #f5f2ff;
            color: #1d0093;
            font-weight: 600;
            padding: 20px 16px;
            border-radius: 8px;
        }

        .files-section-accordion .accordion-button:not(.collapsed) {
            background: #1d0093;
            color: #fff;
        }

        .accordion-button:not(.collapsed)::after {
            filter: invert();
        }

        .files-section-accordion .accordion-item {
            border: none;
        }

        .files-section-accordion .accordion-body {
            padding: 10px 0px;
            border-left: 3px solid #1d0093;
            background: #faf9ff;
            border-radius: 0 0 8px 8px;
        }

        .files-section-accordion .info-row {
            display: flex;
            justify-content: space-between;
            padding: 10px 14px;
            border-bottom: 1px solid #e3ddff;
        }

        .files-section-accordion .info-row:last-child {
            border-bottom: none;
        }

        .files-section-accordion .info-label {
            color: #1d0093;
            font-weight: 600;
            width: 45%;
        }

        .files-section-accordion .info-value {
            text-align: right;
            font-weight: 500;
            width: 55%;
        }

        .files-section-accordion p,
        .files-section-accordion span {
            margin: 0;
            padding: 0;
        }

        /* Tabs Styling */
        .file-tabs-container {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
            padding: 20px;
            height: 100%;
        }

        .file-tabs-container .nav-tabs {
            border-bottom: 2px solid #e3ddff;
            justify-content: space-between;
        }
        .nav-tabs+.tab-content .tab-pane{
         padding:0px;
        }

        .file-tabs-container .nav-link {
            font-size: 16px;
            font-weight: 400;
            line-height: 24px;
            padding: 10px 20px;
            white-space: nowrap;
            display: flex;
            align-items: center;
            gap: 8px;
            color: #1d0093;
            border: 1px solid transparent;
            border-radius: 8px 8px 0 0;
            transition: all 0.3s ease;
        }

        .file-tabs-container .nav-link:hover {
            background-color: #f5f2ff;
            border-color: #e3ddff;
        }

        .file-tabs-container .nav-link.active {
            color: #1d0093;
            background-color: #e3ddff;
            border: 1px solid #e3ddff;
            border-bottom: 1px solid #fff;
            font-weight: 600;
            position: relative;
        }

        .file-tabs-container .nav-link.active::after {
            content: '';
            position: absolute;
            bottom: -2px;
            left: 0;
            width: 100%;
            height: 3px;
            background-color: #1d0093;
        }

        .file-tabs-container .tab-content {
            padding: 25px 0;
        }

        /* Activity Tab */
        .activity-section {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
        }

        .activity-card {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.08);
            padding: 20px;
            height: 100%;
            max-height:700px;
            overflow:scroll;
        }

        .activity-card h4 {
            color: #1d0093;
            font-weight: 600;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #f5f2ff;
        }

        .activity-timeline {
            position: relative;
            padding-left: 30px;
        }

        .activity-timeline::before {
            content: '';
            position: absolute;
            left: 1px;
            top: 0;
            bottom: 0;
            width: 2px;
            background: #e3ddff;
        }

        .activity-item {
            position: relative;
            margin-bottom: 25px;
            padding: 15px;
            background: #f5f2ff;
            border-radius: 8px;
        }

        .activity-item::before {
            content: '';
            position: absolute;
            left: -32px;
            top: 20px;
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background: #1d0093;
            border: 2px solid #fff;
            box-shadow: 0 0 0 2px #1d0093;
        }

        .activity-date {
            font-weight: 600;
            color: #1d0093;
            margin-bottom: 5px;
            font-size: 14px;
        }

        .activity-desc {
            color: #333;
            margin-bottom: 5px;
            font-weight: 500;
        }

        .activity-user {
            font-weight: 600;
            color: #333;
            font-size: 14px;
        }

        .activity-status {
            display: inline-block;
            padding: 3px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            margin-top: 5px;
        }
        .status-review{
         background-color:lightblue;
        }

        .status-pending {
            background: #fff3cd;
            color: #856404;
        }

        .status-completed {
            background: #d1ecf1;
            color: #0c5460;
        }

        .status-in-progress {
            background: #d1e7ff;
            color: #0556a3;
        }

        /* Comments Tab */
        .comment-form {
            margin-bottom: 20px;
            background: #f5f2ff;
            padding: 20px;
            border-radius: 8px;
        }

        .comment-form .ql-toolbar.ql-snow {
            border: 1px solid #e3ddff;
            border-radius: 8px 8px 0 0;
        }

        .comment-form .ql-container.ql-snow {
            border: 1px solid #e3ddff;
            border-top: none;
            border-radius: 0 0 8px 8px;
            min-height: 120px;
        }

        .comment-form .btn-comment {
            background: #1d0093;
            color: #fff;
            font-weight: 600;
            padding: 8px 20px;
            margin-top: 15px;
            transition: all 0.3s ease;
        }

        .comment-form .btn-comment:hover {
            background: #160075;
        }

        .comment-item {
            border-bottom: 1px solid #e3ddff;
            padding: 15px 0;
        }

        .comment-item:last-child {
            border-bottom: none;
        }

        .comment-header {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
        }

        .comment-user {
            font-weight: 600;
            color: #1d0093;
        }

        .comment-time {
            color: #6c757d;
            font-size: 14px;
        }

        .comment-text {
            color: #333;
            margin-bottom: 10px;
        }

        .comment-actions {
            display: flex;
            gap: 15px;
        }

        .comment-action {
            background: none;
            border: none;
            color: #1d0093;
            font-size: 14px;
            cursor: pointer;
            display: flex;
            align-items: center;
            gap: 5px;
            transition: all 0.3s ease;
        }

        .comment-action:hover {
            text-decoration: underline;
        }

        .reply-form {
            margin-top: 15px;
            padding-left: 20px;
            border-left: 3px solid #e3ddff;
        }

        .reply-item {
            margin-top: 15px;
            padding-left: 20px;
            border-left: 3px solid #e3ddff;
        }

        /* To-Dos Tab */
        .todo-form-container {
            background: #f5f2ff;
            padding: 20px;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        .todo-form .ql-toolbar.ql-snow {
            border: 1px solid #e3ddff;
            border-radius: 8px 8px 0 0;
        }

        .todo-form .ql-container.ql-snow {
            border: 1px solid #e3ddff;
            border-top: none;
            border-radius: 0 0 8px 8px;
            min-height: 120px;
        }

        .todo-form .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr 1fr;
            gap: 15px;
            margin-top: 15px;
        }

        .todo-form .form-group {
            margin-bottom: 15px;
        }

        .todo-form label {
            font-weight: 600;
            color: #1d0093;
            margin-bottom: 5px;
        }

        .todo-form .form-control,
        .todo-form .form-select {
            border: 1px solid #e3ddff;
            border-radius: 8px;
            padding: 10px 12px;
        }

        .todo-form .form-control:focus,
        .todo-form .form-select:focus {
            border-color: #1d0093;
            box-shadow: none;
        }

        .todo-form .btn-todo {
            background: #1d0093;
            color: #fff;
            font-weight: 600;
            padding: 10px 25px;
            width: 100%;
            margin-top: 10px;
            transition: all 0.3s ease;
        }

        .todo-form .btn-todo:hover {
            background: #160075;
        }

        .todo-item {
            display: flex;
            align-items: flex-start;
            padding: 15px;
            border-bottom: 1px solid #e3ddff;
            background: #fff;
            border-radius: 8px;
            margin-bottom: 10px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
        }

        .todo-item:hover {
            box-shadow: 0 3px 8px rgba(0, 0, 0, 0.15);
        }

        .todo-item:last-child {
            border-bottom: none;
        }

        .todo-checkbox {
            margin-right: 12px;
            margin-top: 5px;
        }

        .todo-content {
            flex-grow: 1;
        }

        .todo-text {
            color: #333;
            margin-bottom: 5px;
        }

        .todo-text.completed {
            text-decoration: line-through;
            color: #6c757d;
        }

        .todo-meta {
            display: flex;
            gap: 15px;
            font-size: 13px;
            color: #6c757d;
            margin-top: 5px;
            flex-wrap: wrap;
        }

        .todo-meta-item {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .todo-priority {
            display: inline-block;
            padding: 2px 8px;
            border-radius: 12px;
            font-size: 11px;
            font-weight: 600;
        }

        .priority-high {
            background: #ffebee;
            color: #c62828;
        }

        .priority-medium {
            background: #fff8e1;
            color: #ff8f00;
        }

        .priority-low {
            background: #e8f5e9;
            color: #2e7d32;
        }

        .todo-actions {
            display: flex;
            gap: 10px;
        }

        .todo-actions .btn {
            padding: 5px 10px;
            font-size: 14px;
        }

        /* Related Documents Tab */
        .related-document-item {
            display: flex;
            align-items: center;
            padding: 15px;
            border-bottom: 1px solid #e3ddff;
            background: #fff;
            border-radius: 8px;
            margin-bottom: 10px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
        }

        .related-document-item:hover {
            box-shadow: 0 3px 8px rgba(0, 0, 0, 0.15);
        }

        .related-document-item:last-child {
            border-bottom: none;
        }

        .document-icon {
            width: 50px;
            height: 50px;
            background: #f5f2ff;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 15px;
            color: #1d0093;
            font-size: 20px;
        }

        .document-info {
            flex-grow: 1;
        }

        .document-name {
            font-weight: 600;
            color: #333;
            margin-bottom: 5px;
        }

        .document-meta {
            color: #6c757d;
            font-size: 14px;
        }

        .document-history {
            margin-top: 8px;
            padding-top: 8px;
            border-top: 1px dashed #e3ddff;
        }

        .history-item {
            font-size: 12px;
            color: #666;
            margin-bottom: 3px;
        }

        .document-actions {
            display: flex;
            gap: 10px;
        }

        .document-actions .btn {
            padding: 8px 12px;
            font-size: 14px;
        }

        /* Documents Tab */
        .document-card {
            background: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
            overflow: hidden;
            transition: all 0.3s ease;
        }

        .document-card:hover {
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.15);
        }

        .document-card-header {
            background: #f5f2ff;
            padding: 15px 20px;
            border-bottom: 1px solid #e3ddff;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .document-card-title {
            font-weight: 600;
            color: #1d0093;
            margin: 0;
            flex-grow: 1;
        }

        .document-card-body {
            padding: 20px;
        }

        .document-properties {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 15px;
            margin-bottom: 20px;
        }

        .document-property {
            display: flex;
            flex-direction: column;
        }

        .property-label {
            font-weight: 600;
            color: #1d0093;
            font-size: 14px;
            margin-bottom: 5px;
        }

        .property-value {
            color: #333;
            text-wrap-mode:wrap;
        }

        .document-actions-full {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .document-actions-full .btn:hover,
        .document-actions-full .btn:focus,
        .document-actions-full .btn:active {
            background-color: inherit !important;
            color: inherit !important;
            border-color: inherit !important;
            box-shadow: none !important;
            transform: none !important;
        }


        .document-actions-full .btn {
            padding: 8px 16px;
        }

        .btn-preview {
            background: #1d0093;
            color: white;
        }

        .btn-history {
            background: #ffba00;
            color: #000;
        }

        .btn-return {
            background: #dc3545;
            color: white;
        }

        .btn-delete {
            background: #6c757d;
            color: white;
        }

        /* Add Document Tab */
        .add-document-form {
            background: #f5f2ff;
            padding: 25px;
            border-radius: 12px;
            margin-bottom: 20px;
        }

        .add-document-form .form-group {
            margin-bottom: 20px;
        }

        .add-document-form label {
            font-weight: 600;
            color: #1d0093;
            margin-bottom: 8px;
        }

        .add-document-form .form-control,
        .add-document-form .form-select {
            border: 1px solid #e3ddff;
            border-radius: 8px;
            padding: 12px 15px;
            transition: all 0.3s ease;
        }

        .add-document-form .form-control:focus,
        .add-document-form .form-select:focus {
            border-color: #1d0093;
            box-shadow: 0 0 0 0.2rem rgba(29, 0, 147, 0.25);
        }


        .upload-area {
            border: 2px dashed #1d0093;
            border-radius: 8px;
            padding: 40px 20px;
            text-align: center;
            background: #fff;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-bottom: 20px;
        }

        .upload-area:hover {
            background: #f8f9ff;
            border-color: #160075;
        }

        .upload-area.dragover {
            background: #e3ddff;
            border-color: #1d0093;
        }

        .upload-area i {
            font-size: 48px;
            color: #1d0093;
            margin-bottom: 15px;
        }

        .upload-text {
            color: #1d0093;
            font-weight: 600;
            margin-bottom: 10px;
            font-size: 18px;
        }

        .upload-hint {
            color: #6c757d;
            font-size: 14px;
        }

        .file-list {
            margin-top: 15px;
        }

        .file-item {
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 10px 15px;
            background: #fff;
            border-radius: 6px;
            margin-bottom: 8px;
            border: 1px solid #e3ddff;
        }

        .file-info {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .file-name {
            font-weight: 500;
            color: #333;
        }

        .file-size {
            color: #6c757d;
            font-size: 12px;
        }

        .btn-submit {
            background: #1d0093;
            color: #fff;
            font-weight: 600;
            padding: 12px 30px;
            border-radius: 8px;
            transition: all 0.3s ease;
            width: 100%;
            margin-top: 10px;
        }

        .btn-submit:hover {
            background: #160075;
        }

        /* Modal Styling */
        .modal-header {
            background: #f5f2ff;
            border-bottom: 1px solid #e3ddff;
        }

        .modal-title {
            color: #1d0093;
            font-weight: 600;
        }

        .btn-confirm {
            background: #dc3545;
            color: white;
        }

        .btn-cancel {
            background: #6c757d;
            color: white;
        }

        /* Responsive adjustments */
        @media (max-width: 1200px) {
            .todo-form .form-row {
                grid-template-columns: 1fr 1fr;
            }
        }

        @media (max-width: 992px) {
            .activity-section {
                grid-template-columns: 1fr;
            }

            .todo-form .form-row {
                grid-template-columns: 1fr;
            }

            .document-properties {
                grid-template-columns: 1fr;
            }

            .document-actions-full {
                flex-direction: column;
            }
        }

        @media (max-width: 768px) {
            .todo-meta {
                flex-direction: column;
                gap: 5px;
            }

            .document-actions-full {
                flex-direction: column;
            }
        }
        
	  .mention-tag {
	  background-color: #eef4ff;
	  border-radius: 4px;
	  padding: 1px 4px;
	}
	
	.reply-btn {
    display: none !important;
  }
	
        
    </style>
    
    <!-- Comments Modal for particular document -->
<div class="modal fade" id="commentModal" tabindex="-1" aria-hidden="true"  style="display: none">
  <div class="modal-dialog modal-lg">
    <div class="modal-content p-3">
      <div class="modal-header">
        <h5 class="modal-title">Comments</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>

      <div class="modal-body">
        <!-- Comments List -->
        <div id="commentsContainer" style="max-height:400px; overflow-y:auto;"></div>

        <!-- Add new comment -->
        <div class="mt-3">
          <textarea id="newComment" class="form-control mention-textarea" placeholder="Write a comment..."></textarea>
           <ul id="newUserSuggestions" style="display:none;"></ul>
          <button class="btn btn-primary mt-2" id="postCommentBtn">Post Comment</button>
        </div>
      </div>
    </div>
  </div>
</div>

   <!-- Return for Correction -->
<div class="modal fade" id="returnCorrectionModal" tabindex="-1" aria-labelledby="returnCorrectionModalLabel" aria-hidden="true" style="display: none">
  <div class="modal-dialog">
    <div class="modal-content">

      <div class="modal-header">
        <h5 class="modal-title" id="returnCorrectionModalLabel">Return Document for Correction</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>

      <div class="modal-body">
        <p>Are you sure you want to return this document for correction?</p>
        <p class="text-muted">
          This action will send the document back to the submitter with a request for corrections.
        </p>

        <div class="form-group">
          <label for="correctionReason" class="form-label">Reason for Return</label>
          <textarea
            class="form-control"
            id="correctionReason"
            rows="3"
            placeholder="Provide specific reasons for returning this document..."
          ></textarea>
          <span id="rejection-validation" class="hide error-text">
            Return for Correction Comment is required
          </span>
        </div>
      </div>

      <div class="modal-footer">
        <button type="button" class="btn btn-cancel" data-bs-dismiss="modal">Cancel</button>
        <button type="button" class="btn btn-confirm" id="confirmReturn">
          Yes, Return for Correction
        </button>
      </div>

    </div>
  </div>
</div>

<!-- Discard Changes Modal -->
<div class="modal fade" id="discardChangesModal" tabindex="-1" aria-labelledby="discardChangesModalLabel" aria-hidden="true" style="display: none">
  <div class="modal-dialog">
    <div class="modal-content">

      <div class="modal-header">
        <h5 class="modal-title" id="discardChangesModalLabel">Discard Changes</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>

      <div class="modal-body">
        <p>Are you sure you want to discard all changes made to this document?</p>
        <p class="text-muted">
          This action cannot be undone.
        </p>
      </div>

      <div class="modal-footer">
        <button type="button" class="btn btn-cancel" data-bs-dismiss="modal">Cancel</button>
        <button type="button" class="btn btn-danger" id="confirmDiscard">
          Yes, Discard Changes
        </button>
      </div>

    </div>
  </div>
</div>

    
  <!-- Check-In Document Modal -->
 <div class="modal fade" id="checkInDocumentModal" tabindex="-1" aria-labelledby="checkInDocumentModalLabel" aria-hidden="true" style="display: none">
  <div class="modal-dialog">
    <div class="modal-content">

      <!-- Modal Header -->
      <div class="modal-header">
        <h5 class="modal-title" id="checkInDocumentModalLabel">Confirm Document Edit</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>

      <!-- Modal Body -->
      <div class="modal-body">
        <p>Are you sure you want to check in this document after editing?</p>
        <p class="text-muted">Please describe your changes and select the version type for this update.</p>

        <div class="form-group mb-3">
          <label class="form-label fw-bold">Version Type</label>
          <div class="form-check">
            <input class="form-check-input" type="radio" name="versionType" id="majorVersion" value="major" checked>
            <label class="form-check-label" for="majorVersion">Major Version</label>
          </div>
          <div class="form-check">
            <input class="form-check-input" type="radio" name="versionType" id="minorVersion" value="minor">
            <label class="form-check-label" for="minorVersion">Minor Version</label>
          </div>
          <div class="form-check">
            <input class="form-check-input" type="radio" name="versionType" id="keepCurrentVersion" value="keepCurrent">
            <label class="form-check-label" for="keepCurrentVersion">Keep Current Version</label>
          </div>
        </div>

        <div class="form-group">
          <label for="versionNotes" class="form-label fw-bold">Version Notes</label>
          <textarea class="form-control" id="versionNotes" rows="3" placeholder="Describe the changes made in this version..."></textarea>
        </div>
      </div>

      <!-- Modal Footer -->
      <div class="modal-footer">
        <button type="button" class="btn btn-cancel" data-bs-dismiss="modal">Cancel</button>
        <button type="button" class="btn btn-confirm" id="saveCheckInBtn">Yes, Confirm Edit</button>
      </div>

    </div>
  </div>
</div>
    
  <!-- Delete Document Modal -->
  <div class="modal fade" id="deleteDocModal" tabindex="-1" aria-labelledby="deleteDocModalLabel" aria-hidden="true" style="display: none">
  <div class="modal-dialog">
    <div class="modal-content">
      
      <!-- Header -->
      <div class="modal-header">
        <h5 class="modal-title" id="deleteDocModalLabel">Delete Document</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>

      <!-- Body -->
      <div class="modal-body">
        <p class="text-danger fw-bold">Are you sure you want to delete this document?</p>
        <p class="text-muted mb-0">
          Once deleted, this document cannot be recovered.
        </p>
      </div>

      <!-- Footer -->
      <div class="modal-footer">
        <button type="button" class="btn btn-cancel" data-bs-dismiss="modal">Cancel</button>
        <button type="button" class="btn btn-confirm btn-danger" id="confirmDeleteDocButton">
          Yes, Delete Document
        </button>
      </div>

    </div>
  </div>
</div>

<!-- reupload modal -->

<div class="modal fade documents-modal-confirm documents-modal-reupload" id="reuploadModal" tabindex="-1" style="display: none">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title"><i class="fas fa-upload me-2"></i>Reupload Document</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="documents-modal-icon">
                    <i class="fas fa-upload"></i>
                </div>
                <h4 class="mb-3 text-dark">Confirm Reupload</h4>
                <p class="text-muted mb-4">You are about to reupload this document. The previous version will be replaced, and all related stakeholders will be notified.</p>
                
                <div class="mt-4">
                    <label class="form-label text-start w-100">Upload New File</label>
                    <input type="file" id="reuploadFile" class="form-control" accept=".pdf,.doc,.docx,.xls,.xlsx,.jpg,.png" />
                </div>
            </div>
            <div class="modal-footer justify-content-center">
                <button type="button" class="btn documents-btn-modal documents-btn-modal-cancel me-3" data-bs-dismiss="modal">Cancel</button>
                <button type="button" class="btn documents-btn-modal documents-btn-modal-approve" id="confirmReupload">
                    <i class="fas fa-upload me-2"></i>Reupload Document
                </button>
            </div>
        </div>
    </div>
</div>

  
<!-- Workflow Document History Modal -->
<div class="modal fade" id="historyModal" tabindex="-1" aria-labelledby="historyModalLabel" aria-hidden="true" style="display: none">
  <div class="modal-dialog modal-lg">
    <div class="modal-content">

      <!-- Header -->
      <div class="modal-header">
        <h5 class="modal-title" id="historyModalLabel">Workflow History</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>

      <!-- Body -->
      <div class="modal-body">
        <!-- Description -->
        <p class="text-muted mb-3">
          Below is the complete history of this document, including workflow actions, assignees, and comments.
        </p>

        <!-- Task Info Section -->
        <div class="card mb-4 shadow-sm border-0">
          <div class="card-body p-3">
            <h6 class="fw-bold mb-3">Task Information</h6>
            <table class="table table-sm table-bordered align-middle mb-0">
              <thead class="table-light">
                <tr>
                  <th>Task ID</th>
                  <th>Uploaded By</th>
                  <th>Completed On</th>
                </tr>
              </thead>
              <tbody id="taskInfoBody">
                <!-- Filled dynamically -->
              </tbody>
            </table>
          </div>
        </div>

        <!-- Document History Section -->
        <div class="card shadow-sm border-0">
          <div class="card-body p-3">
            <h6 class="fw-bold mb-3">Document History</h6>
            <table class="table table-striped table-hover align-middle" id="logsTable">
              <thead class="table-light">
                <tr>
                  <th>Date & Time</th>
                  <th>Action</th>
                  <th>Previous Assignee</th>
                  <th>New Assignee</th>
                  <th>Comment</th>
                </tr>
              </thead>
              <tbody>
                <!-- Filled dynamically -->
              </tbody>
            </table>
          </div>
        </div>
      </div>

      <!-- Footer -->
      <div class="modal-footer">
        <button type="button" class="btn btn-cancel" data-bs-dismiss="modal">Close</button>
      </div>

    </div>
  </div>
</div>

   <section class="files-section">
    <div class="row align-items-center">

        <div class="col-md-6">
            <h2 class="files-heading" id="fileHeading"></h2>
        </div>

        <div class="col-md-6">
            <div class="action-buttons">

                <div class="file-action-buttons">
                    <button class="df-btn df-approve" id="approveBtn" style="display:none;" onclick="approveRow(this, '')">
                        <i class="fas fa-check"></i>
                        Approve
                    </button>

                    <button class="df-btn df-reject" id="rejectBtn" style="display:none;" onclick="deleteRow(this, '')">
                        <i class="fas fa-times"></i>
                        Reject
                    </button>

                    <button class="df-btn df-assign" id="assignBtn" style="display:none;" onclick="assignRow(this, '')">
                        <i class="fas fa-share-alt"></i>
                        Assign
                    </button>
                </div>

           <!--      <div class="status-dropdown-container">
                    <select class="form-select status-dropdown">
                        <option hidden selected>In Progress</option>
                        <option value="completed">Completed</option>
                        <option value="archived">Archived</option>
                    </select>
                    <i class="fas fa-chevron-down dropdown-arrow"></i>
                </div> -->

                <button class="btn btn-download" id="exportFile">
                    <i class="fas fa-download"></i>
                    Export
                </button>

            </div>
        </div>

    </div>
</section>
    <section class="file-details-view">
        <div class="container-fluid">
            <div class="row pb-4">
                <div class="col-lg-3">
                    <div class="files-section-accordion">

                        <div class="accordion" id="filesAccordion">

                            <div class="accordion-item mb-3">
                                <h2 class="accordion-header" id="documentInfoHead">
                                    <button class="accordion-button collapsed" data-bs-toggle="collapse"
                                        data-bs-target="#documentInfo">
                                        File Information
                                    </button>
                                </h2>
								  <div id="documentInfo" class="accordion-collapse collapse" data-bs-parent="#filesAccordion">
								    <div class="accordion-body">
								        <div class="info-row">
								            <span class="info-label">File Type:</span>
								            <span class="info-value" id="fileType"></span>
								        </div>
								        <div class="info-row">
								            <span class="info-label">Created By:</span>
								            <span class="info-value" id="createdBy"></span>
								        </div>
								        <div class="info-row">
								            <span class="info-label">Approving Authority</span>
								            <span class="info-value" id="reviewingAuthority"></span>
								        </div>
								        <div class="info-row">
								            <span class="info-label">Department:</span>
								            <span class="info-value" id="department"></span>
								        </div>
								        <div class="info-row">
								            <span class="info-label">File Status:</span>
								            <span class="info-value" id="documentStatus"></span>
								        </div>
								        <div class="info-row">
								            <span class="info-label">Submission Date:</span>
								            <span class="info-value" id="submissionDate"></span>
								        </div>
								        <div class="info-row">
								            <span class="info-label">Document Year:</span>
								            <span class="info-value" id="documentYear">2025</span>
								        </div>
								        <div class="info-row">
								            <span class="info-label">Financial Year:</span>
								            <span class="info-value" id="financialYear">2025-26</span>
								        </div>
								
								    </div>
								</div>
                            </div>


                            <div class="accordion-item mb-3">
                                <h2 class="accordion-header" id="priorityHead">
                                    <button class="accordion-button collapsed" data-bs-toggle="collapse"
                                        data-bs-target="#priority">
                                        File Priority
                                    </button>
                                </h2>
                                <div id="priority" class="accordion-collapse collapse" data-bs-parent="#filesAccordion">
                                    <div class="accordion-body">

                                        <div class="info-row">
                                            <span class="info-label">Priority Level:</span>
                                            <span class="info-value">High</span>
                                        </div>

                                        <div class="info-row">
                                            <span class="info-label">Review Model:</span>
                                            <span class="info-value">Department - Applicant</span>
                                        </div>

                                        <div class="info-row">
                                            <span class="info-label">Reviewing as:</span>
                                            <span class="info-value">Applicant</span>
                                        </div>

                                    </div>
                                </div>
                            </div>


                            <div class="accordion-item mb-3">
                                <h2 class="accordion-header" id="statusHead">
                                    <button class="accordion-button collapsed" data-bs-toggle="collapse"
                                        data-bs-target="#currentStatus">
                                        Current Status
                                    </button>
                                </h2>
                                <div id="currentStatus" class="accordion-collapse collapse"
                                    data-bs-parent="#filesAccordion">
                                    <div class="accordion-body">

                                        <div class="info-row"><span class="info-label">Stage:</span><span
                                                class="info-value">Document Verification</span></div>
                                        <div class="info-row"><span class="info-label">Next Action:</span><span
                                                class="info-value">Review Supporting Documents</span></div>
                                        <div class="info-row"><span class="info-label">Last Action Taken:</span><span
                                                class="info-value">Initial Screening</span></div>
                                        <div class="info-row"><span class="info-label">Next Review Date:</span><span
                                                class="info-value">December 10, 2025</span></div>
                                        <div class="info-row"><span class="info-label">Review Session:</span><span
                                                class="info-value">Morning</span></div>

                                    </div>
                                </div>
                            </div>


                            <div class="accordion-item mb-3">
                                <h2 class="accordion-header" id="clientHead">
                                    <button class="accordion-button collapsed" data-bs-toggle="collapse"
                                        data-bs-target="#client">
                                        File Owner
                                    </button>
                                </h2>
                                <div id="client" class="accordion-collapse collapse" data-bs-parent="#filesAccordion">
                                    <div class="accordion-body">
                                        <div class="info-row">
                                            <span class="info-label">Created By:</span>
                                            <span class="info-value"  id="ownerBy"></span>
                                        </div>
                                         <div class="info-row">
								            <span class="info-label">Department:</span>
								            <span class="info-value" id="creatorDepartment"></span>
								        </div>
                                    </div>
                                </div>
                            </div>


                            <div class="accordion-item mb-3">
                                <h2 class="accordion-header" id="historyHead">
                                    <button class="accordion-button collapsed" data-bs-toggle="collapse"
                                        data-bs-target="#history">
                                        Review History
                                    </button>
                                </h2>
                                <div id="history" class="accordion-collapse collapse" data-bs-parent="#filesAccordion">
                                    <div class="accordion-body">
                                        <div class="info-row">
                                            <span class="info-label">November 5, 2025:</span>
                                            <span class="info-value">Initial Review Completed</span>
                                        </div>
                                        <div class="info-row">
                                            <span class="info-label">November 12, 2025:</span>
                                            <span class="info-value">Additional Info Requested</span>
                                        </div>
                                        <div class="info-row">
                                            <span class="info-label">November 20, 2025:</span>
                                            <span class="info-value">Supporting Docs Submitted</span>
                                        </div>
                                    </div>
                                </div>
                            </div>

                        </div>

                    </div>

                </div>
                <div class="col-lg-9">
                    <div class="file-tabs-container">
                        <ul class="nav nav-tabs" id="fileTabs" role="tablist">
                            <li class="nav-item" role="presentation">
                                <button class="nav-link active" id="activity-tab" data-bs-toggle="tab"
                                    data-bs-target="#activity" type="button" role="tab" aria-controls="activity"
                                    aria-selected="true">
                                    <i class="fas fa-history"></i> Activity / History
                                </button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="comments-tab" data-bs-toggle="tab"
                                    data-bs-target="#comments" type="button" role="tab" aria-controls="comments"
                                    aria-selected="false">
                                    <i class="fas fa-comments"></i> Note Sheet
                                </button>
                            </li>
                           <!--  <li class="nav-item" role="presentation">
                                <button class="nav-link" id="todos-tab" data-bs-toggle="tab" data-bs-target="#todos"
                                    type="button" role="tab" aria-controls="todos" aria-selected="false">
                                    <i class="fas fa-tasks"></i> To-Dos
                                </button>
                            </li> -->
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="related-documents-tab" data-bs-toggle="tab"
                                    data-bs-target="#related-documents" type="button" role="tab"
                                    aria-controls="related-documents" aria-selected="false">
                                    <i class="fas fa-file-alt"></i> Related Files
                                </button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="documents-tab" data-bs-toggle="tab"
                                    data-bs-target="#documents" type="button" role="tab" aria-controls="documents"
                                    aria-selected="false">
                                    <i class="fas fa-folder"></i> Documents
                                </button>
                            </li>
                            <li class="nav-item" role="presentation">
                                <button class="nav-link" id="add-document-tab" data-bs-toggle="tab"
                                    data-bs-target="#add-document" type="button" role="tab" aria-controls="add-document"
                                    aria-selected="false">
                                    <i class="fas fa-plus-circle"></i> Add Document
                                </button>
                            </li>
                        </ul>
                        <div class="tab-content" id="fileTabsContent">
                            <!-- Activity Tab -->
                            <div class="tab-pane fade show active" id="activity" role="tabpanel"
                                aria-labelledby="activity-tab">
                                <!-- <div class="activity-section">
                                    <div class="activity-card">
                                        <h4>Recent Activity</h4>
                                        <div class="activity-timeline">

                                            <div class="activity-item">
                                                <div class="activity-date">October 30, 2025 - 10:30 AM</div>
                                                <div class="activity-desc">Document created for Negative Liability
                                                    Refund</div>
                                                <div class="activity-user">Performed by: John Doe</div>
                                                <span class="activity-status status-completed">Completed</span>
                                            </div>

                                            <div class="activity-item">
                                                <div class="activity-date">November 5, 2025 - 2:15 PM</div>
                                                <div class="activity-desc">Document forwarded for initial review</div>
                                                <div class="activity-user">Performed by: Jane Smith</div>
                                                <span class="activity-status status-completed">Completed</span>
                                            </div>

                                            <div class="activity-item">
                                                <div class="activity-date">November 20, 2025 - 11:00 AM</div>
                                                <div class="activity-desc">Supporting documents uploaded</div>
                                                <div class="activity-user">Performed by: GST Officer</div>
                                                <span class="activity-status status-in-progress">In Progress</span>
                                            </div>

                                        </div>
                                    </div>

                                    <div class="activity-card">
                                        <h4>Document History</h4>
                                        <div class="activity-timeline">

                                            <div class="activity-item">
                                                <div class="activity-date">December 10, 2025 - 9:45 AM</div>
                                                <div class="activity-desc">Next review scheduled</div>
                                                <div class="activity-user">Performed by: Admin Officer</div>
                                                <span class="activity-status status-pending">Pending</span>
                                            </div>

                                            <div class="activity-item">
                                                <div class="activity-date">January 15, 2026 - 10:00 AM</div>
                                                <div class="activity-desc">Final verification expected</div>
                                                <div class="activity-user">Performed by: Reviewing Authority</div>
                                                <span class="activity-status status-pending">Pending</span>
                                            </div>

                                            <div class="activity-item">
                                                <div class="activity-date">February 1, 2026 - 3:30 PM</div>
                                                <div class="activity-desc">Document closure and archiving</div>
                                                <div class="activity-user">Performed by: Admin Department</div>
                                                <span class="activity-status status-pending">Pending</span>
                                            </div>

                                        </div>
                                    </div>
                                </div> -->

                            </div>

                            <!-- Comments Tab -->
                            <div class="tab-pane fade" id="comments" role="tabpanel" aria-labelledby="comments-tab">
                                <div class="comment-form">
                                 <!--    <div id="commentEditor"></div> -->
                                 <textarea id="newFolderComment" class="form-control mention-textarea" rows="3" placeholder="Write your comment..."></textarea>
                                       <ul id="userSuggestions" style="display:none;"></ul>
                                    <button class="btn btn-comment" id="addCommentBtn">Add Note</button>
                                </div>
                                <div class="comments-list" id="commentsList">
                           <!--          <div class="comment-item">
                                        <div class="comment-header">
                                            <span class="comment-user">John Doe</span>
                                            <span class="comment-time">October 30, 2025 - 10:45 AM</span>
                                        </div>
                                        <div class="comment-text">
                                            Please ensure all supporting documents are submitted by next week.
                                        </div>
                                        <div class="comment-actions">
                                            <button class="comment-action reply-btn">
                                                <i class="fas fa-reply"></i> Reply
                                            </button>
                                            <button class="comment-action">
                                                <i class="fas fa-thumbs-up"></i> Like (2)
                                            </button>
                                        </div>
                                        <div class="reply-form" style="display: none;">
                                            <div id="replyEditor"></div>
                                            <button class="btn btn-comment mt-2 add-reply-btn">Add Reply</button>
                                        </div>
                                        <div class="reply-item">
                                            <div class="comment-header">
                                                <span class="comment-user">Jane Smith</span>
                                                <span class="comment-time">October 30, 2025 - 11:20 AM</span>
                                            </div>
                                            <div class="comment-text">
                                                I'll make sure to submit them by Friday.
                                            </div>
                                            <div class="comment-actions">
                                                <button class="comment-action">
                                                    <i class="fas fa-thumbs-up"></i> Like (1)
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="comment-item">
                                        <div class="comment-header">
                                            <span class="comment-user">Robert Johnson</span>
                                            <span class="comment-time">November 1, 2025 - 3:20 PM</span>
                                        </div>
                                        <div class="comment-text">
                                            I've reviewed the initial filing. Everything looks in order.
                                        </div>
                                        <div class="comment-actions">
                                            <button class="comment-action reply-btn">
                                                <i class="fas fa-reply"></i> Reply
                                            </button>
                                            <button class="comment-action">
                                                <i class="fas fa-thumbs-up"></i> Like (3)
                                            </button>
                                        </div>
                                        <div class="reply-form" style="display: none;">
                                            <div id="replyEditor2"></div>
                                            <button class="btn btn-comment mt-2 add-reply-btn">Add Reply</button>
                                        </div>
                                    </div> -->
                                </div>
                            </div>

                            <!-- To-Dos Tab -->
                            <div class="tab-pane fade" id="todos" role="tabpanel" aria-labelledby="todos-tab">
                                <div class="todo-form-container">
                                    <form class="todo-form">
                                        <div id="todoEditor"></div>
                                        <div class="form-row">
                                            <div class="form-group">
                                                <label for="dueDate">Due Date</label>
                                                <input type="date" class="form-control" id="dueDate">
                                            </div>
                                            <div class="form-group">
                                                <label for="todoPriority">Priority</label>
                                                <select class="form-select" id="todoPriority">
                                                    <option value="">Select Priority</option>
                                                    <option value="high">High</option>
                                                    <option value="medium">Medium</option>
                                                    <option value="low">Low</option>
                                                </select>
                                            </div>
                                            <div class="form-group">
                                                <label for="reminder">Auto Reminder</label>
                                                <select class="form-select" id="reminder">
                                                    <option value="">Select Reminder</option>
                                                    <option value="1day">1 Day Before</option>
                                                    <option value="2days">2 Days Before</option>
                                                    <option value="1week">1 Week Before</option>
                                                    <option value="2weeks">2 Weeks Before</option>
                                                </select>
                                            </div>
                                        </div>
                                        <div class="form-row">
                                            <div class="form-group">
                                                <label for="assignTo">Assign To</label>
                                                <select class="form-select" id="assignTo">
                                                    <option value="">Select Team Member</option>
                                                    <option value="john">John Doe</option>
                                                    <option value="jane">Jane Smith</option>
                                                    <option value="robert">Robert Johnson</option>
                                                    <option value="sarah">Sarah Williams</option>
                                                </select>
                                            </div>
                                            <div class="form-group">
                                                <label for="category">Category</label>
                                                <select class="form-select" id="category">
                                                    <option value="">Select Category</option>
                                                    <option value="review">Document Review</option>
                                                    <option value="followup">Follow-up</option>
                                                    <option value="research">Research</option>
                                                    <option value="meeting">Meeting Preparation</option>
                                                </select>
                                            </div>
                                            <div class="form-group">
                                                <label for="estimatedTime">Estimated Time (Hours)</label>
                                                <input type="number" class="form-control" id="estimatedTime" min="0.5"
                                                    step="0.5" placeholder="e.g., 2.5">
                                            </div>
                                        </div>
                                        <button type="button" class="btn btn-todo" id="addTodoBtn">Add To-Do</button>
                                    </form>
                                </div>
                                <div class="todos-list" id="todosList">
                                    <div class="todo-item">
                                        <input type="checkbox" class="todo-checkbox" checked>
                                        <div class="todo-content">
                                            <div class="todo-text completed">Submit initial documents to the department
                                            </div>
                                            <div class="todo-meta">
                                                <span class="todo-meta-item"><i class="far fa-calendar"></i> Due: Nov
                                                    10, 2025</span>
                                                <span class="todo-meta-item"><i class="far fa-bell"></i> Reminder: 2
                                                    Days Before</span>
                                                <span class="todo-meta-item"><i class="far fa-user"></i> Assigned to:
                                                    John Doe</span>
                                                <span class="todo-priority priority-high">High Priority</span>
                                                <span class="todo-meta-item"><i class="far fa-clock"></i> Est: 3
                                                    hours</span>
                                            </div>
                                        </div>
                                        <div class="todo-actions">
                                            <button class="btn btn-sm btn-outline-primary"><i
                                                    class="fas fa-edit"></i></button>
                                            <button class="btn btn-sm btn-outline-danger"><i
                                                    class="fas fa-trash"></i></button>
                                        </div>
                                    </div>
                                    <div class="todo-item">
                                        <input type="checkbox" class="todo-checkbox">
                                        <div class="todo-content">
                                            <div class="todo-text">Prepare for next review with all evidence</div>
                                            <div class="todo-meta">
                                                <span class="todo-meta-item"><i class="far fa-calendar"></i> Due: Nov
                                                    25, 2025</span>
                                                <span class="todo-meta-item"><i class="far fa-bell"></i> Reminder: 1
                                                    Week Before</span>
                                                <span class="todo-meta-item"><i class="far fa-user"></i> Assigned to:
                                                    Jane Smith</span>
                                                <span class="todo-priority priority-medium">Medium Priority</span>
                                                <span class="todo-meta-item"><i class="far fa-clock"></i> Est: 5
                                                    hours</span>
                                            </div>
                                        </div>
                                        <div class="todo-actions">
                                            <button class="btn btn-sm btn-outline-primary"><i
                                                    class="fas fa-edit"></i></button>
                                            <button class="btn btn-sm btn-outline-danger"><i
                                                    class="fas fa-trash"></i></button>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Related Documents Tab -->
                            <div class="tab-pane fade" id="related-documents" role="tabpanel"
                                aria-labelledby="related-documents-tab">
                                <div id="relatedDocumentsContainer"></div>
                                
                               <!--  <div class="related-document-item">
                                    <div class="document-icon">
                                        <i class="fas fa-file-pdf"></i>
                                    </div>
                                    <div class="document-info">
                                        <div class="document-name">Initial Refund Application.pdf</div>
                                        <div class="document-meta">Uploaded: October 30, 2025 - Size: 2.4 MB - Version:
                                            1.2</div>
                                        <div class="document-history">
                                            <div class="history-item"><strong>Version History:</strong></div>
                                            <div class="history-item">v1.2 (Nov 15, 2025) - Updated financial figures
                                            </div>
                                            <div class="history-item">v1.1 (Nov 5, 2025) - Added supporting documents
                                            </div>
                                            <div class="history-item">v1.0 (Oct 30, 2025) - Initial submission</div>
                                        </div>
                                    </div>
                                    <div class="document-actions">
                                        <button class="btn btn-sm btn-outline-primary"><i class="fas fa-eye"></i>
                                            View</button>
                                        <button class="btn btn-sm btn-outline-success"><i class="fas fa-download"></i>
                                            Download</button>
                                    </div>
                                </div>
                                <div class="related-document-item">
                                    <div class="document-icon">
                                        <i class="fas fa-file-word"></i>
                                    </div>
                                    <div class="document-info">
                                        <div class="document-name">Supporting Evidence.docx</div>
                                        <div class="document-meta">Uploaded: November 2, 2025 - Size: 1.8 MB - Version:
                                            1.0</div>
                                        <div class="document-history">
                                            <div class="history-item"><strong>Version History:</strong></div>
                                            <div class="history-item">v1.0 (Nov 2, 2025) - Initial submission</div>
                                        </div>
                                    </div>
                                    <div class="document-actions">
                                        <button class="btn btn-sm btn-outline-primary"><i class="fas fa-eye"></i>
                                            View</button>
                                        <button class="btn btn-sm btn-outline-success"><i class="fas fa-download"></i>
                                            Download</button>
                                    </div>
                                </div>
                                <div class="related-document-item">
                                    <div class="document-icon">
                                        <i class="fas fa-file-excel"></i>
                                    </div>
                                    <div class="document-info">
                                        <div class="document-name">Financial Calculations.xlsx</div>
                                        <div class="document-meta">Uploaded: November 5, 2025 - Size: 3.1 MB - Version:
                                            2.1</div>
                                        <div class="document-history">
                                            <div class="history-item"><strong>Version History:</strong></div>
                                            <div class="history-item">v2.1 (Nov 20, 2025) - Corrected formula errors
                                            </div>
                                            <div class="history-item">v2.0 (Nov 12, 2025) - Added quarterly breakdown
                                            </div>
                                            <div class="history-item">v1.0 (Nov 5, 2025) - Initial calculations</div>
                                        </div>
                                    </div>
                                    <div class="document-actions">
                                        <button class="btn btn-sm btn-outline-primary"><i class="fas fa-eye"></i>
                                            View</button>
                                        <button class="btn btn-sm btn-outline-success"><i class="fas fa-download"></i>
                                            Download</button>
                                    </div>
                                </div> -->
                            </div>

                            <!-- Documents Tab -->
                            <div class="tab-pane fade" id="documents" role="tabpanel" aria-labelledby="documents-tab">
                               <!--  <div class="document-card">
                                    <div class="document-card-header">
                                        <h5 class="document-card-title">Refund Application Main Document</h5>
                                        <span class="badge bg-success">Active</span>
                                    </div>
                                    <div class="document-card-body">
                                        <div class="document-properties">
                                            <div class="document-property">
                                                <span class="property-label">File Name</span>
                                                <span class="property-value">refund_application_main_v2.pdf</span>
                                            </div>
                                            <div class="document-property">
                                                <span class="property-label">File Size</span>
                                                <span class="property-value">2.4 MB</span>
                                            </div>
                                            <div class="document-property">
                                                <span class="property-label">Upload Date</span>
                                                <span class="property-value">November 15, 2025</span>
                                            </div>
                                            <div class="document-property">
                                                <span class="property-label">Last Modified</span>
                                                <span class="property-value">November 20, 2025</span>
                                            </div>
                                            <div class="document-property">
                                                <span class="property-label">Version</span>
                                                <span class="property-value">2.0</span>
                                            </div>
                                            <div class="document-property">
                                                <span class="property-label">Status</span>
                                                <span class="property-value">Under Review</span>
                                            </div>
                                        </div>
                                        <div class="document-actions-full">
                                            <button class="btn btn-preview">
                                                <i class="fas fa-eye"></i> Preview Document
                                            </button>
                                            <button class="btn btn-history">
                                                <i class="fas fa-history"></i> View History
                                            </button>
                                            <button class="btn btn-return" data-bs-toggle="modal"
                                                data-bs-target="#returnCorrectionModal">
                                                <i class="fas fa-undo"></i> Return for Correction
                                            </button>
                                            <button class="btn btn-outline-primary">
                                                <i class="fas fa-edit"></i> Edit Properties
                                            </button>
                                            <button class="btn btn-outline-success">
                                                <i class="fas fa-download"></i> Download
                                            </button>
                                            <button class="btn btn-delete">
                                                <i class="fas fa-trash"></i> Delete
                                            </button>
                                        </div>
                                    </div>
                                </div>

                                <div class="document-card">
                                    <div class="document-card-header">
                                        <h5 class="document-card-title">Financial Evidence Package</h5>
                                        <span class="badge bg-warning">Pending Review</span>
                                    </div>
                                    <div class="document-card-body">
                                        <div class="document-properties">
                                            <div class="document-property">
                                                <span class="property-label">File Name</span>
                                                <span class="property-value">financial_evidence_package.zip</span>
                                            </div>
                                            <div class="document-property">
                                                <span class="property-label">File Size</span>
                                                <span class="property-value">5.7 MB</span>
                                            </div>
                                            <div class="document-property">
                                                <span class="property-label">Upload Date</span>
                                                <span class="property-value">November 18, 2025</span>
                                            </div>
                                            <div class="document-property">
                                                <span class="property-label">Last Modified</span>
                                                <span class="property-value">November 18, 2025</span>
                                            </div>
                                            <div class="document-property">
                                                <span class="property-label">Version</span>
                                                <span class="property-value">1.0</span>
                                            </div>
                                            <div class="document-property">
                                                <span class="property-label">Status</span>
                                                <span class="property-value">Awaiting Verification</span>
                                            </div>
                                        </div>
                                        <div class="document-actions-full">
                                            <button class="btn btn-preview">
                                                <i class="fas fa-eye"></i> Preview Document
                                            </button>
                                            <button class="btn btn-history">
                                                <i class="fas fa-history"></i> View History
                                            </button>
                                            <button class="btn btn-return" data-bs-toggle="modal"
                                                data-bs-target="#returnCorrectionModal">
                                                <i class="fas fa-undo"></i> Return for Correction
                                            </button>
                                            <button class="btn btn-outline-primary">
                                                <i class="fas fa-edit"></i> Edit Properties
                                            </button>
                                            <button class="btn btn-outline-success">
                                                <i class="fas fa-download"></i> Download
                                            </button>
                                            <button class="btn btn-delete">
                                                <i class="fas fa-trash"></i> Delete
                                            </button>
                                        </div>
                                    </div>
                                </div>

                                <div class="document-card">
                                    <div class="document-card-header">
                                        <h5 class="document-card-title">Legal Compliance Certificate</h5>
                                        <span class="badge bg-success">Approved</span>
                                    </div>
                                    <div class="document-card-body">
                                        <div class="document-properties">
                                            <div class="document-property">
                                                <span class="property-label">File Name</span>
                                                <span class="property-value">compliance_certificate_v3.pdf</span>
                                            </div>
                                            <div class="document-property">
                                                <span class="property-label">File Size</span>
                                                <span class="property-value">1.2 MB</span>
                                            </div>
                                            <div class="document-property">
                                                <span class="property-label">Upload Date</span>
                                                <span class="property-value">November 10, 2025</span>
                                            </div>
                                            <div class="document-property">
                                                <span class="property-label">Last Modified</span>
                                                <span class="property-value">November 25, 2025</span>
                                            </div>
                                            <div class="document-property">
                                                <span class="property-label">Version</span>
                                                <span class="property-value">3.0</span>
                                            </div>
                                            <div class="document-property">
                                                <span class="property-label">Status</span>
                                                <span class="property-value">Certified</span>
                                            </div>
                                        </div>
                                        <div class="document-actions-full">
                                            <button class="btn btn-preview">
                                                <i class="fas fa-eye"></i> Preview Document
                                            </button>
                                            <button class="btn btn-history">
                                                <i class="fas fa-history"></i> View History
                                            </button>
                                            <button class="btn btn-return" data-bs-toggle="modal"
                                                data-bs-target="#returnCorrectionModal">
                                                <i class="fas fa-undo"></i> Return for Correction
                                            </button>
                                            <button class="btn btn-outline-primary">
                                                <i class="fas fa-edit"></i> Edit Properties
                                            </button>
                                            <button class="btn btn-outline-success">
                                                <i class="fas fa-download"></i> Download
                                            </button>
                                            <button class="btn btn-delete">
                                                <i class="fas fa-trash"></i> Delete
                                            </button>
                                        </div>
                                    </div>
                                </div> -->
                            </div>

                            <!-- Add Document Tab -->
                            <div class="tab-pane fade" id="add-document" role="tabpanel"
                                aria-labelledby="add-document-tab">
                                <div class="add-document-form">
                                    <div class="form-group">
                                        <label for="uploadDocumentName">Document Name *</label>
                                        <input type="text" class="form-control" id="uploadDocumentName"
                                            placeholder="Enter document name" required>
                                      <span id="uploadDocumentNameValidation" class="hide error-text">Document Name cannot be empty</span>
                                    </div>

                                    <div class="form-group">
                                        <label for="uplaodDocumentDescription">Document Description</label>
                                        <textarea class="form-control" id="uplaodDocumentDescription" rows="4"
                                            placeholder="Enter document description..."></textarea>
                                      <span id="uplaodDocumentDescriptionValidation" class="hide error-text">Document Description cannot be empty</span>
                                    </div>

                                    <div class="form-group">
                                        <label>Upload Document *</label>
                                        <div class="upload-area" id="uploadArea">
                                            <i class="fas fa-cloud-upload-alt"></i>
                                            <div class="upload-text">Drag & Drop files here or click to upload</div>
                                            <div class="upload-hint">Supports PDF, DOC, DOCX, XLS, XLSX (Max 10MB)</div>
                                        </div>
                                        <input type="file" id="newUploadFile" style="display:none;" accept=".pdf,.doc,.docx,.xls,.xlsx" />
                                         <span id="newUploadFileValidation" class="hide error-text">Please select a file</span>
                                        <div class="file-list" id="fileList"></div>
                                    </div>

                                    <button type="button" class="btn btn-submit" id="confirmUploadButton">
                                        <i class="fas fa-plus-circle"></i> Add Document
                                    </button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

    </section>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.quilljs.com/1.3.6/quill.js"></script>

<%
    long CurrentUserId = themeDisplay.getUserId();
%>
    <script>
        // Initialize Quill editors
        const commentEditor = new Quill('#commentEditor', {
            theme: 'snow',
            placeholder: 'Add a comment...',
            modules: {
                toolbar: [
                    ['bold', 'italic', 'underline'],
                    [{ 'list': 'ordered' }, { 'list': 'bullet' }],
                    ['link']
                ]
            }
        });

        const replyEditor = new Quill('#replyEditor', {
            theme: 'snow',
            placeholder: 'Add a reply...',
            modules: {
                toolbar: [
                    ['bold', 'italic', 'underline'],
                    [{ 'list': 'ordered' }, { 'list': 'bullet' }],
                    ['link']
                ]
            }
        });

        const replyEditor2 = new Quill('#replyEditor2', {
            theme: 'snow',
            placeholder: 'Add a reply...',
            modules: {
                toolbar: [
                    ['bold', 'italic', 'underline'],
                    [{ 'list': 'ordered' }, { 'list': 'bullet' }],
                    ['link']
                ]
            }
        });

        const todoEditor = new Quill('#todoEditor', {
            theme: 'snow',
            placeholder: 'Add a to-do item...',
            modules: {
                toolbar: [
                    ['bold', 'italic', 'underline'],
                    [{ 'list': 'ordered' }, { 'list': 'bullet' }],
                    ['link']
                ]
            }
        });

        // Comments functionality
/*         document.getElementById('addCommentBtn').addEventListener('click', function () {
            const commentText = commentEditor.root.innerHTML;
            if (commentText && commentText !== '<p><br></p>') {
                const commentsList = document.getElementById('commentsList');
                const now = new Date();
                const dateString = now.toLocaleDateString('en-US', { year: 'numeric', month: 'long', day: 'numeric' }) + ' - ' +
                    now.toLocaleTimeString('en-US', { hour: '2-digit', minute: '2-digit' });

                const commentItem = document.createElement('div');
                commentItem.className = 'comment-item';
                commentItem.innerHTML = `
                    <div class="comment-header">
                        <span class="comment-user">You</span>
                        <span class="comment-time">${dateString}</span>
                    </div>
                    <div class="comment-text">${commentText}</div>
                    <div class="comment-actions">
                        <button class="comment-action reply-btn">
                            <i class="fas fa-reply"></i> Reply
                        </button>
                        <button class="comment-action">
                            <i class="fas fa-thumbs-up"></i> Like (0)
                        </button>
                    </div>
                    <div class="reply-form" style="display: none;">
                        <div class="reply-editor"></div>
                        <button class="btn btn-comment mt-2 add-reply-btn">Add Reply</button>
                    </div>
                `;

                commentsList.prepend(commentItem);
                commentEditor.root.innerHTML = '';

                 Initialize reply editor for new comment
                const newReplyEditor = new Quill(commentItem.querySelector('.reply-editor'), {
                    theme: 'snow',
                    placeholder: 'Add a reply...',
                    modules: {
                        toolbar: [
                            ['bold', 'italic', 'underline'],
                            [{ 'list': 'ordered' }, { 'list': 'bullet' }],
                            ['link']
                        ]
                    }
                });

                // Add event listeners for reply buttons
                const replyBtn = commentItem.querySelector('.reply-btn');
                const replyForm = commentItem.querySelector('.reply-form');
                const addReplyBtn = commentItem.querySelector('.add-reply-btn');

                replyBtn.addEventListener('click', function () {
                    replyForm.style.display = replyForm.style.display === 'none' ? 'block' : 'none';
                });

                addReplyBtn.addEventListener('click', function () {
                    const replyText = newReplyEditor.root.innerHTML;
                    if (replyText && replyText !== '<p><br></p>') {
                        const replyItem = document.createElement('div');
                        replyItem.className = 'reply-item';
                        replyItem.innerHTML = `
                            <div class="comment-header">
                                <span class="comment-user">You</span>
                                <span class="comment-time">${dateString}</span>
                            </div>
                            <div class="comment-text">${replyText}</div>
                            <div class="comment-actions">
                                <button class="comment-action">
                                    <i class="fas fa-thumbs-up"></i> Like (0)
                                </button>
                            </div>
                        `;

                        commentItem.insertBefore(replyItem, replyForm);
                        newReplyEditor.root.innerHTML = '';
                        replyForm.style.display = 'none';
                    }
                });
            }
        }); */

        // Initialize existing reply buttons
        document.querySelectorAll('.reply-btn').forEach(button => {
            button.addEventListener('click', function () {
                const replyForm = this.closest('.comment-item').querySelector('.reply-form');
                replyForm.style.display = replyForm.style.display === 'none' ? 'block' : 'none';
            });
        });

        // Initialize existing add reply buttons
        document.querySelectorAll('.add-reply-btn').forEach(button => {
            button.addEventListener('click', function () {
                const replyForm = this.closest('.reply-form');
                const replyEditor = this.previousElementSibling.querySelector('.ql-editor');
                const replyText = replyEditor.innerHTML;

                if (replyText && replyText !== '<p><br></p>') {
                    const commentItem = this.closest('.comment-item');
                    const now = new Date();
                    const dateString = now.toLocaleDateString('en-US', { year: 'numeric', month: 'long', day: 'numeric' }) + ' - ' +
                        now.toLocaleTimeString('en-US', { hour: '2-digit', minute: '2-digit' });

                    const replyItem = document.createElement('div');
                    replyItem.className = 'reply-item';
                    replyItem.innerHTML = `
                        <div class="comment-header">
                            <span class="comment-user">You</span>
                            <span class="comment-time">${dateString}</span>
                        </div>
                        <div class="comment-text">${replyText}</div>
                        <div class="comment-actions">
                            <button class="comment-action">
                                <i class="fas fa-thumbs-up"></i> Like (0)
                            </button>
                        </div>
                    `;

                    commentItem.insertBefore(replyItem, replyForm);
                    replyEditor.innerHTML = '';
                    replyForm.style.display = 'none';
                }
            });
        });

        // To-Dos functionality
        document.getElementById('addTodoBtn').addEventListener('click', function () {
            const todoText = todoEditor.root.innerHTML;
            const dueDate = document.getElementById('dueDate').value;
            const priority = document.getElementById('todoPriority').value;
            const reminder = document.getElementById('reminder').value;
            const assignTo = document.getElementById('assignTo').value;
            const category = document.getElementById('category').value;
            const estimatedTime = document.getElementById('estimatedTime').value;

            if (todoText && todoText !== '<p><br></p>' && dueDate && priority && reminder && assignTo && category && estimatedTime) {
                const todosList = document.getElementById('todosList');

                // Format date for display
                const dueDateObj = new Date(dueDate);
                const formattedDate = dueDateObj.toLocaleDateString('en-US', { year: 'numeric', month: 'long', day: 'numeric' });

                // Get assignee name
                const assigneeName = document.getElementById('assignTo').options[document.getElementById('assignTo').selectedIndex].text;

                // Get priority text and class
                let priorityText = '';
                let priorityClass = '';
                switch (priority) {
                    case 'high':
                        priorityText = 'High Priority';
                        priorityClass = 'priority-high';
                        break;
                    case 'medium':
                        priorityText = 'Medium Priority';
                        priorityClass = 'priority-medium';
                        break;
                    case 'low':
                        priorityText = 'Low Priority';
                        priorityClass = 'priority-low';
                        break;
                }

                const todoItem = document.createElement('div');
                todoItem.className = 'todo-item';
                todoItem.innerHTML = `
                    <input type="checkbox" class="todo-checkbox">
                    <div class="todo-content">
                        <div class="todo-text">${todoText}</div>
                        <div class="todo-meta">
                            <span class="todo-meta-item"><i class="far fa-calendar"></i> Due: ${formattedDate}</span>
                            <span class="todo-meta-item"><i class="far fa-bell"></i> Reminder: ${document.getElementById('reminder').options[document.getElementById('reminder').selectedIndex].text}</span>
                            <span class="todo-meta-item"><i class="far fa-user"></i> Assigned to: ${assigneeName}</span>
                            <span class="todo-priority ${priorityClass}">${priorityText}</span>
                            <span class="todo-meta-item"><i class="far fa-clock"></i> Est: ${estimatedTime} hours</span>
                        </div>
                    </div>
                    <div class="todo-actions">
                        <button class="btn btn-sm btn-outline-primary"><i class="fas fa-edit"></i></button>
                        <button class="btn btn-sm btn-outline-danger"><i class="fas fa-trash"></i></button>
                    </div>
                `;

                todosList.appendChild(todoItem);

                // Reset form
                todoEditor.root.innerHTML = '';
                document.getElementById('dueDate').value = '';
                document.getElementById('todoPriority').value = '';
                document.getElementById('reminder').value = '';
                document.getElementById('assignTo').value = '';
                document.getElementById('category').value = '';
                document.getElementById('estimatedTime').value = '';

                // Add event listeners to new elements
                const newCheckbox = todoItem.querySelector('.todo-checkbox');
                const newDeleteBtn = todoItem.querySelector('.btn-outline-danger');

                newCheckbox.addEventListener('change', function () {
                    const todoTextElement = todoItem.querySelector('.todo-text');
                    if (this.checked) {
                        todoTextElement.classList.add('completed');
                    } else {
                        todoTextElement.classList.remove('completed');
                    }
                });

                newDeleteBtn.addEventListener('click', function () {
                    todoItem.remove();
                });
            } else {
                alert('Please fill all fields for the to-do item.');
            }
        });

        // Initialize existing to-do functionality
        document.querySelectorAll('.todo-checkbox').forEach(checkbox => {
            checkbox.addEventListener('change', function () {
                const todoText = this.closest('.todo-item').querySelector('.todo-text');
                if (this.checked) {
                    todoText.classList.add('completed');
                } else {
                    todoText.classList.remove('completed');
                }
            });
        });

        document.querySelectorAll('.todo-actions .btn-outline-danger').forEach(button => {
            button.addEventListener('click', function () {
                this.closest('.todo-item').remove();
            });
        });

        // Document management functionality
        document.querySelectorAll('.btn-delete').forEach(button => {
            button.addEventListener('click', function () {
                const documentCard = this.closest('.document-card');
                const documentName = documentCard.querySelector('.document-card-title').textContent;

                if (confirm(`Are you sure you want to delete "${documentName}"? This action cannot be undone.`)) {
                    documentCard.remove();
                }
            });
        });

        // Return for Correction Modal functionality
 /*        document.getElementById('confirmReturn').addEventListener('click', function () {
            const reason = document.getElementById('correctionReason').value;
            const modal = bootstrap.Modal.getInstance(document.getElementById('returnCorrectionModal'));

            alert('Document has been returned for correction.' + (reason ? `\nReason: ${reason}` : ''));
            modal.hide();

            // Reset the form
            document.getElementById('correctionReason').value = '';
        });
 */
        // Add Document functionality
        const uploadArea = document.getElementById('uploadArea');
        const fileList = document.getElementById('fileList');
        let uploadedFile = null;
/* 
        uploadArea.addEventListener('click', function () {
            // Create a file input element
            const fileInput = document.createElement('input');
            fileInput.type = 'file';
            fileInput.accept = '.pdf,.doc,.docx,.xls,.xlsx';
            fileInput.style.display = 'none';

            fileInput.addEventListener('change', function (e) {
                if (e.target.files.length > 0) {
                    const file = e.target.files[0];
                    handleFileUpload(file);
                }
            });

            document.body.appendChild(fileInput);
            fileInput.click();
            document.body.removeChild(fileInput);
        }); */
        
        uploadArea.addEventListener('click', function () {
        	  document.getElementById('newUploadFile').click();
        	});

        	// Handle file selection
        	document.getElementById('newUploadFile').addEventListener('change', function (e) {
        	  if (e.target.files.length > 0) {
        	    const file = e.target.files[0];
        	    handleFileUpload(file);
        	  }
        	});

        // Drag and drop functionality
        uploadArea.addEventListener('dragover', function (e) {
            e.preventDefault();
            uploadArea.classList.add('dragover');
        });

        uploadArea.addEventListener('dragleave', function () {
            uploadArea.classList.remove('dragover');
        });

        uploadArea.addEventListener('drop', function (e) {
            e.preventDefault();
            uploadArea.classList.remove('dragover');

            if (e.dataTransfer.files.length > 0) {
                const file = e.dataTransfer.files[0];
                handleFileUpload(file);
            }
        });

        function handleFileUpload(file) {
            // Check file size (10MB limit)
            if (file.size > 10 * 1024 * 1024) {
                alert('File size exceeds 10MB limit. Please choose a smaller file.');
                return;
            }

            // Check file type
            var allowedTypes = [
                'application/pdf',
                'application/msword',
                'application/vnd.openxmlformats-officedocument.wordprocessingml.document',
                'application/vnd.ms-excel',
                'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
            ];

            if (allowedTypes.indexOf(file.type) === -1) {
                alert('Please select a valid file type (PDF, DOC, DOCX, XLS, XLSX).');
                return;
            }

            // Store uploaded file globally
            uploadedFile = file;

            // Convert size to KB
            var fileSizeKB = (file.size / 1024).toFixed(2);

            // Display file info using concatenation
            fileList.innerHTML =
                '<div class="file-item">' +
                    '<div class="file-info">' +
                        '<i class="fas fa-file"></i>' +
                        '<div>' +
                            '<div class="file-name">' + file.name + '</div>' +
                            '<div class="file-size">' + fileSizeKB + ' KB</div>' +
                        '</div>' +
                    '</div>' +
                    '<button class="btn btn-sm btn-outline-danger remove-file">' +
                        '<i class="fas fa-times"></i>' +
                    '</button>' +
                '</div>';

            // Add event listener for remove button
            document.querySelector('.remove-file').addEventListener('click', function () {
                uploadedFile = null;
                fileList.innerHTML = '';
            });
        }


      function getFileIcon(fileType) {
            if (fileType === 'application/pdf') return 'fa-file-pdf text-danger';
            if (fileType.includes('word')) return 'fa-file-word text-primary';
            if (fileType.includes('excel') || fileType.includes('sheet')) return 'fa-file-excel text-success';
            return 'fa-file';
        }

        function formatFileSize(bytes) {
            if (bytes === 0) return '0 Bytes';
            const k = 1024;
            const sizes = ['Bytes', 'KB', 'MB', 'GB'];
            const i = Math.floor(Math.log(bytes) / Math.log(k));
            return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + ' ' + sizes[i];
        };
        
        document.addEventListener("DOMContentLoaded", function() {
        	debugger;
        	  const approverUserId = sessionStorage.getItem("approverUserId");
        	  const folderCreatorId = sessionStorage.getItem("folderCreatorId");
        	  const nhoAdmin = sessionStorage.getItem("nhoAdmin") === "true";
              const currentUserId = <%= CurrentUserId %>;
              if (parseInt(approverUserId) === currentUserId || nhoAdmin) {
            	    document.getElementById("approveBtn").style.display = "inline-block";
            	}
              if (parseInt(folderCreatorId) != currentUserId ) { 
          	    document.getElementById("assignBtn").style.display = "inline-block";
                document.getElementById("rejectBtn").style.display = "inline-block";

          	}
        	getUsers();
        	const folderName = sessionStorage.getItem("folderName");
        	const folderId = sessionStorage.getItem("folderId");

        	console.log("Hidden Folder Details:",  folderName);

            if (folderName) {
            	 document.getElementById('fileHeading').textContent = 'File Workflow: ' + folderName;
            	 getFileHistory(folderId);
            	 getFolderDetails(folderId); 
            }
        });
        
        document.getElementById("documents-tab").addEventListener("click", function() {
        	const folderId = sessionStorage.getItem("folderId");
            if (folderId) {
                fetchAssignedFiles(folderId);
            }
        });
        
        document.getElementById("related-documents-tab").addEventListener("click", function() {
    		debugger;
           getRelatedFiles();
         });
        
        document.getElementById("activity-tab").addEventListener("click", function() {
    		debugger;
    		const folderId = sessionStorage.getItem("folderId");
    		getFileHistory(folderId);
         });
        
        document.getElementById("comments-tab").addEventListener("click", function() {
    		debugger;
    		const folderId = sessionStorage.getItem("folderId");
    		getFileComments(folderId);
         });
        
        document.getElementById("addCommentBtn").addEventListener("click", function() {
    		debugger;
    		const folderId = sessionStorage.getItem("folderId");
    		var newFolderComment = $("#newFolderComment").val();
    		submitFileComment(folderId,newFolderComment);
         });
    	
        document.getElementById("exportFile").addEventListener("click", function() {
    		debugger;
    		const folderId = sessionStorage.getItem("folderId");
    		exportFile(folderId);
         });
    	
    </script>
    
    <%}%>
    
    <style>
    
     /* Assign Modal Specific Styles */
    .documents-modal-assign .assign-modal-content {
        border: none;
        border-radius: 16px;
        box-shadow: 0 15px 50px rgba(29, 0, 147, 0.15);
        overflow: hidden;
    }

    .documents-modal-assign .assign-modal-header {
        background: linear-gradient(135deg, #1d0093 0%, #2a00b8 100%);
        color: white;
        border-bottom: none;
        padding: 25px 30px 20px;
        position: relative;
    }

    .documents-modal-assign .assign-modal-header::after {
        content: '';
        position: absolute;
        bottom: 0;
        left: 0;
        right: 0;
        height: 4px;
        background: linear-gradient(90deg, #ff6b6b, #4ecdc4, #45b7d1, #96ceb4, #ffeaa7);
        background-size: 500% 100%;
        animation: assign-gradientShift 8s ease infinite;
    }

    @keyframes assign-gradientShift {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    .documents-modal-assign .assign-modal-title {
        color: white;
        font-weight: 700;
        font-size: 1.3rem;
        display: flex;
        align-items: center;
        margin: 0;
    }

    .documents-modal-assign .assign-modal-body {
        padding: 30px;
        text-align: center;
        background: #fff;
    }

    .documents-modal-assign .assign-modal-footer {
        border-top: 1px solid #eef2ff;
        padding: 25px 30px;
        background: #f8f9ff;
        justify-content: center;
    }

    .documents-modal-assign .assign-modal-icon {
        font-size: 4.5rem;
        margin-bottom: 20px;
        color: #1d0093;
        background: linear-gradient(135deg, #1d0093, #2a00b8);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
    }

    .documents-modal-assign .assign-modal-heading {
        color: #1d0093;
        font-weight: 700;
        font-size: 1.5rem;
        margin-bottom: 1rem;
    }

    .documents-modal-assign .assign-modal-description {
        font-size: 1rem;
        line-height: 1.5;
        max-width: 500px;
        margin-left: auto;
        margin-right: auto;
    }

    .documents-modal-assign .assign-document-info {
        background: #f8f9ff;
        border-radius: 12px;
        padding: 20px;
        margin: 20px 0;
        border-left: 4px solid #1d0093;
        box-shadow: 0 4px 12px rgba(29, 0, 147, 0.08);
        text-align: left;
    }

    .documents-modal-assign .assign-document-info strong {
        color: #1d0093;
        font-size: 0.9rem;
    }

    .documents-modal-assign .assign-document-info span {
        color: #495057;
        font-weight: 500;
    }

    .documents-modal-assign .assign-form-label {
        color: #1d0093;
        margin-bottom: 8px;
        font-size: 0.95rem;
        font-weight: 600;
        display: block;
    }

    .documents-modal-assign .assign-form-control {
        border-radius: 8px;
        padding: 10px 15px;
        border: 1px solid #d1d5ff;
        transition: all 0.3s ease;
        width: 100%;
        font-size: 0.95rem;
    }

    .documents-modal-assign .assign-form-control:focus {
        border-color: #1d0093;
        box-shadow: 0 0 0 0.2rem rgba(29, 0, 147, 0.15);
        outline: none;
    }

    .documents-modal-assign .assign-input-group {
        display: flex;
        align-items: stretch;
        position: relative;
    }

    .documents-modal-assign .assign-input-icon {
        background-color: #f8f9ff;
        border: 1px solid #d1d5ff;
        border-right: none;
        border-radius: 8px 0 0 8px;
        padding: 10px 15px;
        display: flex;
        align-items: center;
        color: #1d0093;
        transition: all 0.3s ease;
    }

    .documents-modal-assign .assign-textarea-icon {
        align-items: flex-start;
        padding-top: 12px;
    }

    .documents-modal-assign .assign-input-group .assign-form-control {
        border-left: none;
        border-radius: 0 8px 8px 0;
    }

    .documents-modal-assign .assign-input-group:focus-within .assign-input-icon {
        border-color: #1d0093;
        background-color: #eef2ff;
    }

    .documents-modal-assign .assign-textarea {
        resize: vertical;
        min-height: 100px;
    }

    .documents-modal-assign .assign-btn {
        padding: 12px 30px;
        border-radius: 10px;
        font-weight: 600;
        font-size: 0.9rem;
        border: none;
        transition: all 0.3s ease;
        min-width: 140px;
        display: flex;
        align-items: center;
        justify-content: center;
    }

    .documents-modal-assign .assign-btn-primary {
        background: linear-gradient(135deg, #1d0093, #2a00b8);
        color: white;
        box-shadow: 0 4px 15px rgba(29, 0, 147, 0.2);
    }

    .documents-modal-assign .assign-btn-primary:hover {
        background: linear-gradient(135deg, #17007a, #2200a0);
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(29, 0, 147, 0.3);
    }

    .documents-modal-assign .assign-btn-cancel {
        background: #6c757d;
        color: white;
        box-shadow: 0 4px 15px rgba(108, 117, 125, 0.2);
    }

    .documents-modal-assign .assign-btn-cancel:hover {
        background: #5a6268;
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(108, 117, 125, 0.3);
    }

    .documents-modal-assign .assign-error-text {
        display: block;
        margin-top: 5px;
        font-size: 0.8rem;
        color: #dc3545;
    }

    .documents-modal-assign .hide {
        display: none;
    }

    /* Responsive adjustments */
    @media (max-width: 768px) {
        .documents-modal-assign .row.align-items-end {
            flex-direction: column;
        }
        
        .documents-modal-assign .col-md-6 {
            width: 100%;
            margin-bottom: 1rem;
        }
        
        .documents-modal-assign .col-md-6:last-child {
            margin-bottom: 0;
        }
    }
    
    
    /* Custom Modal Styling */
      .documents-modal-confirm .modal-content {
        border: none;
        border-radius: 16px;
        box-shadow: 0 10px 40px rgba(0,0,0,0.1);
        overflow: hidden;
    }

    .documents-modal-confirm .modal-header {
        background: linear-gradient(135deg, #1d0093 0%, #2a00b8 100%);
        color: white;
        border-bottom: none;
        padding: 25px 30px;
    }

    .documents-modal-confirm .modal-title {
        color: white;
        font-weight: 700;
        font-size: 1.3rem;
    }

    .documents-modal-confirm .modal-body {
        padding: 30px;
        text-align: center;
    }

    .documents-modal-confirm .modal-footer {
        border-top: 1px solid #e3ddff;
        padding: 25px 30px;
        background: #f8f9ff;
    }

    .documents-modal-icon {
        font-size: 4rem;
        margin-bottom: 20px;
    }

    .documents-modal-approve .documents-modal-icon {
        color: #28a745;
    }

    .documents-modal-reject .documents-modal-icon {
        color: #dc3545;
    }

    .documents-modal-document-info {
        background: #f8f9ff;
        border-radius: 10px;
        padding: 15px;
        margin: 20px 0;
        border-left: 4px solid #1d0093;
    }

    .documents-modal-document-info strong {
        color: #1d0093;
    }

    .documents-btn-modal {
        padding: 12px 30px;
        border-radius: 10px;
        font-weight: 600;
        font-size: 0.9rem;
        border: none;
        transition: all 0.3s ease;
        min-width: 140px;
    }

    .documents-btn-modal-approve {
        background: linear-gradient(135deg, #28a745, #20c997);
        color: white;
    }

    .documents-btn-modal-approve:hover {
        background: linear-gradient(135deg, #218838, #1e9e7f);
        transform: translateY(-2px);
        box-shadow: 0 4px 15px rgba(40, 167, 69, 0.3);
    }

    .documents-btn-modal-reject {
        background: linear-gradient(135deg, #dc3545, #e83e8c);
        color: white;
    }

    .documents-btn-modal-reject:hover {
        background: linear-gradient(135deg, #c82333, #d91a7a);
        transform: translateY(-2px);
        box-shadow: 0 4px 15px rgba(220, 53, 69, 0.3);
    }

    .documents-btn-modal-cancel {
        background: #6c757d;
        color: white;
    }

    .documents-btn-modal-cancel:hover {
        background: #5a6268;
        transform: translateY(-2px);
        box-shadow: 0 4px 15px rgba(108, 117, 125, 0.3);
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        .documents-table-header {
            padding: 15px 20px;
        }
        
        .documents-table-header h3 {
            font-size: 1.3rem;
        }
        
        #documentsDataTable thead th,
        #documentsDataTable tbody td {
            padding: 12px 10px;
        }
        
        .documents-action-buttons {
            flex-direction: column;
            gap: 6px;
        }
        
        .documents-btn-action {
            width: 32px;
            height: 32px;
            font-size: 0.8rem;
        }
        
        .documents-table-controls {
            padding: 15px 20px;
        }
    }

    @media (max-width: 576px) {
        .documents-data-table-container {
            border-radius: 12px;
            margin: 10px;
        }
        
        .documents-table-header {
            padding: 12px 15px;
        }
        
        .documents-table-header h3 {
            font-size: 1.1rem;
        }
        
        #documentsDataTable thead th {
            font-size: 0.8rem;
            padding: 10px 8px;
        }
        
        #documentsDataTable tbody td {
            padding: 10px 8px;
            font-size: 0.85rem;
        }
        
        .documents-pagination .page-link {
            padding: 8px 12px;
            font-size: 0.8rem;
            margin: 0 2px;
            min-width: 40px;
        }
    }
    
    </style>
    <!-- Approval Modal -->
    <div class="modal fade documents-modal-confirm documents-modal-approve" id="approveModal" tabindex="-1" style="display: none">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-check-circle me-2"></i>Approve Document</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="documents-modal-icon">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <h4 class="mb-3 text-dark">Confirm Approval</h4>
                    <p class="text-muted mb-4">You are about to approve this document. This action will move the document to the next stage and notify all stakeholders.</p>
                    
                    <div class="documents-modal-document-info">
                        <div class="row">
                            <div class="col-6">
                                <strong>Document ID:</strong><br>
                                <span id="approveDocId">-</span>
                            </div>
                            <div class="col-6">
                                <strong>File Name:</strong><br>
                                <span id="approveFileName">-</span>
                            </div>
                        </div>
                    </div>
                    
                   <!--  <div class="mt-4">
                        <label class="form-label text-start w-100">Additional Comments (Optional)</label>
                        <textarea class="form-control" rows="3" placeholder="Add any additional comments or notes..."></textarea>
                    </div> -->
                </div>
                <div class="modal-footer justify-content-center">
                    <button type="button" class="btn documents-btn-modal documents-btn-modal-cancel me-3" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn documents-btn-modal documents-btn-modal-approve" id="confirmApprove">
                        <i class="fas fa-check me-2"></i>Approve Document
                    </button>
                </div>
            </div>
        </div>
    </div>
    
     <!-- Rejection Modal -->
    <div class="modal fade documents-modal-confirm documents-modal-reject" id="rejectModal" tabindex="-1" style="display: none">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title"><i class="fas fa-times-circle me-2"></i>Reject Document</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="documents-modal-icon">
                        <i class="fas fa-times-circle"></i>
                    </div>
                    <h4 class="mb-3 text-dark">Confirm Rejection</h4>
                    <p class="text-muted mb-4">You are about to reject this document. Please provide a detailed reason for rejection as it will be shared with the document owner.</p>
                    
                    <div class="documents-modal-document-info">
                        <div class="row">
                            <div class="col-6">
                                <strong>Document ID:</strong><br>
                                <span id="rejectDocId">-</span>
                            </div>
                            <div class="col-6">
                                <strong>File Name:</strong><br>
                                <span id="rejectFileName">-</span>
                            </div>
                        </div>
                    </div>
                    
                    <div class="mt-4">
                        <label class="form-label text-start w-100">Reason for Rejection <span class="text-danger">*</span></label>
                        <textarea class="form-control" rows="3" id="rejectionComment" placeholder="Please provide detailed reason for rejection..." required></textarea>
                        <div class="form-text text-danger">This field is required for rejection.</div>
                    </div>
                </div>
                <div class="modal-footer justify-content-center">
                    <button type="button" class="btn documents-btn-modal documents-btn-modal-cancel me-3" data-bs-dismiss="modal">Cancel</button>
                    <button type="button" class="btn documents-btn-modal documents-btn-modal-reject" id="confirmReject">
                        <i class="fas fa-times me-2"></i>Reject Document
                    </button>
                </div>
            </div>
        </div>
    </div>
    
    <!-- Assign Modal -->
<div class="modal fade documents-modal-confirm documents-modal-assign" id="assignModal" tabindex="-1" style="display: none;">
    <div class="modal-dialog modal-dialog-centered modal-lg">
        <div class="modal-content assign-modal-content">
            <div class="modal-header assign-modal-header">
                <h5 class="modal-title assign-modal-title"><i class="fas fa-user-plus me-2"></i>Assign Task</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
            </div>

            <div class="modal-body assign-modal-body">
                <div class="assign-modal-icon">
                    <i class="fas fa-user-plus"></i>
                </div>
                <h4 class="assign-modal-heading mb-3">Assign File</h4>
                <p class="assign-modal-description text-muted mb-4">
                    Select a department and user to assign this File. Once assigned, the selected user will be notified.
                </p>

                <div class="assign-document-info mb-4">
                    <div class="row">
                        <div class="col-6">
                            <strong>Document ID:</strong><br>
                            <span id="assignDocId">-</span>
                        </div>
                        <div class="col-6">
                            <strong>File Name:</strong><br>
                            <span id="assignFileName">-</span>
                        </div>
                    </div>
                </div>

                <!-- Department and User in one row -->
                <div class="row align-items-end mb-4">
                    <div class="col-md-6">
                        <div class="assign-form-group">
                            <label for="departmentDropdown" class="assign-form-label">Department:</label>
                            <div class="assign-input-group">
                                <span class="assign-input-icon">
                                    <i class="fas fa-building"></i>
                                </span>
                                <select id="departmentDropdown" class="assign-form-control">
                                    <option value="">-- Select Department --</option>
                                    <%
                                        java.util.List<Organization> allOrgs =
                                            OrganizationLocalServiceUtil.getOrganizations(QueryUtil.ALL_POS, QueryUtil.ALL_POS);
                                        for (Organization org : allOrgs) {
                                    %>
                                        <option value="<%= org.getOrganizationId() %>"><%= org.getName() %></option>
                                    <%
                                        }
                                    %>
                                </select>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="assign-form-group">
                            <label for="assignUserDropdown" class="assign-form-label">User:</label>
                            <div class="assign-input-group">
                                <span class="assign-input-icon">
                                    <i class="fas fa-user"></i>
                                </span>
                                <select id="assignUserDropdown" class="assign-form-control"></select>
                            </div>
                            <span id="user-validation" class="assign-error-text hide">User cannot be empty.</span>
                        </div>
                    </div>
                </div>

                <!-- Comment Textarea -->
                <div class="assign-form-group mb-3">
                    <label for="assignComment" class="assign-form-label">Comment:</label>
                    <div class="assign-input-group">
                        <span class="assign-input-icon assign-textarea-icon">
                            <i class="fas fa-comment"></i>
                        </span>
                        <textarea id="assignComment" class="assign-form-control assign-textarea" rows="3" placeholder="Enter your comment..."></textarea>
                    </div>
                    <span id="assignComment-validation" class="assign-error-text hide">Assign Comment cannot be empty.</span>
                </div>
            </div>

            <div class="modal-footer assign-modal-footer">
                <button type="button" class="btn assign-btn assign-btn-cancel me-3" data-bs-dismiss="modal">
                    <i class="fas fa-times me-2"></i>Cancel
                </button>
                <button type="button" class="btn assign-btn assign-btn-primary" id="confirmAssignButton">
                    <i class="fas fa-user-check me-2"></i>Assign Task
                </button>
            </div>
        </div>
    </div>
</div>

<script>

//approve file code

var approveRowReference = null;
var approveFolderId = null;

function approveRow(button,folderId) {
debugger;

if(folderId==""){
	 folderId = sessionStorage.getItem("folderId");
	 currentDocumentId = folderId;
     currentDocumentName = sessionStorage.getItem("folderName");
}else{
  currentDocumentId = $(button).data('sno');
currentDocumentName = $(button).data('filename');
}
  
$('#approveDocId').text('DOC-' + currentDocumentId.toString().padStart(3, '0'));
$('#approveFileName').text(currentDocumentName);
approveFolderId = folderId;
approveRowReference = $(button).closest("tr");
$('#approveModal').modal('show');
}

$(document).on("click", "#confirmApprove", function () {
	debugger;
    if (approveRowReference === null || approveFolderId === null) return;
    updateDocumentStatus("","","approve","","",approveFolderId);
});


//assign file code

var assignRowReference = null;
var assignId = null;
var assignFolderId = null;

function assignRow(button,folderId) {
debugger;
if(folderId==""){
	 folderId = sessionStorage.getItem("folderId");
	 assignDocId = folderId;
	 assignFileName = sessionStorage.getItem("folderName");
}else{
	assignDocId = $(button).data('sno');
	assignFileName = $(button).data('filename');
}
$('#assignDocId').text('DOC-' + assignDocId.toString().padStart(3, '0'));
$('#assignFileName').text(assignFileName);
   
assignFolderId = folderId;
assignRowReference = $(button).closest("tr");
$('#assignModal').modal('show');
}

$(document).on("click", "#confirmAssignButton", function () {
 debugger;
	let userId=$("#assignUserDropdown").val();
	let comment=$("#assignComment").val();
   if  (assignRowReference === null || userId === null || assignFolderId === null || comment.trim() === ''){
   	if(userId === null){
   		$("#user-validation").removeClass("hide");
   	}else{
   		$("#user-validation").addClass("hide");
   	}
   	if(comment.trim() === ''){
   		$("#assignComment-validation").removeClass("hide");
   	}else{
   		$("#assignComment-validation").addClass("hide");
   	}
   	return;
   }
   updateDocumentStatus("","","assign",userId,comment,assignFolderId);
});


//complete file reject code
var rejectFolderId=null;
var deleteRowReference = null;

function deleteRow(button,folderId) {
	debugger;
	if(folderId==""){
		 folderId = sessionStorage.getItem("folderId");
		 rejectDocId = folderId;
		 rejectFileName = sessionStorage.getItem("folderName");
	}else{
		rejectDocId = $(button).data('sno');
		rejectFileName = $(button).data('filename');
	}
        
$('#rejectDocId').text('DOC-' + rejectDocId.toString().padStart(3, '0'));
$('#rejectFileName').text(rejectFileName);
rejectFolderId = folderId;
deleteRowReference = $(button).closest("tr");
$('#rejectModal').modal('show');
}

$(document).on("click", "#confirmReject", function () {
  debugger;
	let comment=$("#rejectionComment").val();
    if (deleteRowReference === null || rejectFolderId === null || comment.trim() === '') {
    	if(comment.trim() === ''){
    		$("#rejection-validation").removeClass("hide");
    	}else{
    		$("#rejection-validation").addClass("hide");
    	}
    	return;
    }
    updateDocumentStatus("","","reject","",comment,rejectFolderId);
});

</script>