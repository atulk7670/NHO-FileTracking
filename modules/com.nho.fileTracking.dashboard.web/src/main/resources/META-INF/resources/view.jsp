<%@ include file="/init.jsp" %>
<%@ include file="/js/common-js.jsp"%>
<style>
:root {
  /* --font-heading: "Playfair", serif,"Playfair Display";
  --font-body: "Helvetica Neue", Helvetica, Arial, sans-serif;
  --color-dark : #000000;
  --color-light : #FFFFFF;
  --color-light-bg : #FBF9F6;
  --color-gray : #EEEEEE;
  --color-gray-2 : #363636;
  --color-blue : #2367A0;
  --color-dark-blue : #064E8B;
  --btn-yellow : #E79800;
  --btn-light-purple :#3E4ACC; */
  --color-light-blue: #75f;
  --color-dark-blue: #1d0093;
}
* {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
}
body {
    font-family: Inter, sans-serif;
    font-weight: 400;
    /* color: var(--color-dark); */
}
header{
    .navbar {
        border-bottom: 1px solid #898989;
        background: #fff !important;
        list-style: none;
        padding: 0;
        .navbar-brand {
            width: 120px;
            margin-right: 5px;
        }
        .collapse.navbar-collapse {
            justify-content: space-between;
        }
        .dropdown-toggle::after {
            display: none;
        }
        .nav-item {
            padding: 0 8px;
            display: flex;
            align-items: center;
            .nav-link{
                font-optical-sizing: auto;
                font-weight: 400;
                font-style: normal;
                font-size: 16px;
                color: #000;
            }
        }
    }
}
.msg-wrapper {
    .common-dark-bg {
        background: var(--color-dark-blue);
    }
    .msg-box {
        background: #fdd106;
        width: 257px;
        padding: 10px 20px 10px calc(var(--bs-gutter-x) * .5);
        gap: 10px;
        display: flex;
        align-items: center;
        .content {
            font-size: 20px;
            font-weight: 600;
            line-height: 24px;
            color: var(--color-dark-blue);
        }
    }
    .msg-slider {
        flex: 1 1;
        padding: 0;
    }
    .marquee-wrapper {
        display: flex;
        flex-direction: row;
        color:#fff;
        overflow: hidden;
        position: relative;
        border-radius: 10px;
        padding: 10px 0;
        .marquee {
            display: flex;
            animation: scroll 15s linear infinite;
        }
        .marquee-content {
            display: inline-block;
            white-space: nowrap;
            padding-right: 480px; /* space between repeats */
            font-size: 16px;
            font-weight: 700;
            .head {
                color: #fdd106;
            }
            .para {
                color: #fff;
            }
        }

        @keyframes scroll {
            0% {
                transform: translateX(0);
            }
            100% {
                transform: translateX(-50%);
            }
        }
    }
}
.file-detail {
    padding: 0 20px;
    .breadcrumb-item {
        margin-right: 8px;
        color: #898989 !important;
        a {
            font-optical-sizing: auto;
            font-weight: 400;
            font-style: normal;
            text-decoration: none;
            color: inherit;
            cursor: pointer;
        }
    }
    .breadcrumb-item+.breadcrumb-item {
        padding-left: 0;
    }
    .breadcrumb-item+.breadcrumb-item::before {
        color: #898989;
        content: var(--bs-breadcrumb-divider, ">");
    }
    .breadcrumb_active {
        font-weight: 400;
        color: #000 !important;
    }
}
.file-detail-wrapper {
    font-family: Inter;
    a {
        text-decoration: none;
    }
    .total-active-file {
        background-color: var(--color-dark-blue);
        padding: 30px;
        height: 100%;
        border-radius: 50px;
        min-height: 352px;
        color: #fff;
        .active-count-box {
            margin-top: 25px;
            display: flex;
            gap: 20px;
            .active-count {
                margin-top: -18px;
            }
        }
        .file-status {
            gap: 20px;
            .file-status-heading {
                color: #fff;
                font-size: 16px;
                line-height: 19.36px;
                font-weight: 700;
                .file-status-count {
                    font-weight: 400;
                }
            }
        }
    }

    .upcoming-details {
        background-color: var(--color-light-blue);
        padding: 30px;
        border-radius: 50px;
        height: 100%;
        position: relative;
        color: #fff;
        .upcoming-details-head {
            display: flex;
            justify-content: space-between;
        }
        .upcoming-details-date {
            font-weight: 700;
            font-size: 16px;
            line-height: 24px;
        }
        .upcoming-details-content {
            font-weight: 400;
            font-size: 14px;
            line-height: 21px;
            margin-top: 22px;
        }
    }

    .document-detail {
        background-color: var(--color-dark-blue);
        padding: 30px;
        border-radius: 50px;
        height: 100%;
        position: relative;
        color: #fff;
        .content {
            display: flex;
            margin-bottom: 30px;
            margin-top: 36px;
        }
        .doc-count {
            margin-top: -18px;
        }
    }

    .recent-file-activity {
        background-color: var(--color-light-blue);
        padding: 30px 40px;
        border-radius: 50px;
        min-height: 367px;
        color:#fff;
        .recent-file-activity-head {
            justify-content: space-between;
            padding-right: 35px;
            .activity-info {
                display: flex;
                gap: 20px;
                background-color: var(--color-dark-blue);
                border-radius: 20px;
                padding: 5px 18px;
                margin-top: 30px;
                margin-bottom: 10px;
                justify-content: space-between;
                .info-time, .info-user {
                    font-size: 16px;
                    font-weight: 700;
                    line-height: 24px;
                    margin-bottom: 0;
                    .info-username {
                        font-size: 14px;
                        font-weight: 400;
                    }
                }
            }
        }
        .recent-file-activity-sub-heading {
            font-size: 14px;
            color: var(--color-dark-blue);
            font-weight: 700;
            line-height: 21px;
        }
        .recent-file-activity-para {
            color: #fff;
            font-weight: 400;
            font-size: 16px;
            line-height: 21px;
            margin-top: 5px;
            font-family: Inter;
            word-wrap: break-word;
        }
        .recent-file-activity-info {
            display: flex;
            gap: 20px;
            background-color: var(--color-dark-blue);
            border-radius: 20px;
            padding: 5px 18px;
            margin-top: 15px;
            margin-bottom: 35px;
            .recent-file-activity-info-heading {
                font-size: 12px;
                font-weight: 700;
                line-height: 24px;
                margin-bottom: 0;
            }
            .recent-file-activity-info-content {
                font-size: 14px;
                font-weight: 400;
            }
        }
    }

    .client-detail {
        background-color: var(--color-dark-blue);
        padding: 30px;
        border-radius: 50px;
        height: 100%;
        position: relative;
        color: #fff;
        .client-detail-box {
            display: flex;
            margin-top: 36px;
            .client-detail-count {
                margin-top: -18px;
            }
        }
        
    }

    .to-do {
        background-color: var(--color-light-blue);
        padding: 30px;
        border-radius: 50px;
        height: 100%;
        position: relative;
        color: #fff;
        .to-do-head {
            display: flex;
            justify-content: space-between;
        }
        .to-do-list {
            margin: 20px 0 0;
            .to-do-item-box {
                display: flex;
                gap: 5px;
                .to-do-item {
                    font-size: 16px;
                }
            }
        }
    }

    .all-user-details {
        height: 100%;
        background-color: var(--color-dark-blue);
        border-radius: 50px;
        color: #fff;
        .all-user-wrapper {
            text-align: center;
            padding-top: 5px;
            padding-bottom: 6px;
            .heading {
                padding-top: 24px;
            }
            .all-user-box {
                margin-top: 24px;
                .all-user-count {
                    line-height: 90px;
                    margin-bottom: 40px;
                }
            }
        }
        .invoice-wrapper {
            padding-left: 78px;
            .heading {
                padding-top: 24px;
            }
            .invoice-inner-section {
                display: flex;
                margin-bottom: 70px;
                margin-top: 38px;
            }
        }
    }
    .upcoming-todo {
        padding-left: 40px;
        margin-bottom: 20px;
        .upcoming-todo-wrapper {
            margin: 20px -13px;
            background-color: #f55;
            height: 100%;
            border-radius: 50px;
            .upcoming-todo-head {
                display: flex;
                padding: 50px 90px 0 50px;
                justify-content: space-between;
                align-items: center;
            }
            .upcoming-todo-view-box {
                padding: 10px 50px 25px;
            }
        }
    }

    .calendar-view {
        background-color: #1d0093;
        color: #fff;
        margin-top: 20px;
        padding: 30px 28px;
        border-radius: 50px;
        width: 73.8%;
        margin-left: 12px;
        .calendar-header {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 20px;
            margin-bottom: 1.5em;
            #prevMonth, #nextMonth {
                height: 40px;
                width: 40px;
                background-color: #fff;
                border-radius: 10px;
                font-size: 22px;
                font-weight: 700; 
                color: var(--color-dark-blue);
            }
            #prevMonth::before {
                content: "<";
            }
            #nextMonth::before {
                content: ">";
            }
        }
        .calendar {
            width: 100%;
            border-radius: 32px;
            overflow: hidden;
            background-color: #fff;
            thead {
                background-color: #75f;
                color: #fff !important;
                th {
                    border: 1px solid #ddd;
                    padding: 0 14px;
                    text-align: center;
                    height: 50px !important;
                    color: #fff;
                    font-size: 16px;
                    line-height: 16px;
                }
            }
            tbody {
                td {
                    color : var(--color-light-blue);
                    border: 1px solid #ddd;
                    padding: 0 14px;
                    text-align: center;
                    height: 50px !important;
                    font-size: 16px;
                    line-height: 16px;
                }
                
            }
        }
    }
}
.separator {
    width: 66%;
    margin: 10px auto;
    margin-top: 28px !important;
    border-top-style: solid;
    opacity: 1;
    height: 2px;
    background-color: #fff;
}
.view-all {
    position: absolute;
    bottom: 30px;
}
.commonButton {
    min-height: 36px;
    min-width: 120px;
    border: none;
    border-radius: 20px;
    background-color: #fdd106;
    color: var(--color-dark-blue);
    text-decoration: underline !important;
}
.heading {
    font-size: 30px;
    color: #fff;
    font-family: Inter;
    font-weight: 700;
    line-height: 36px;
}
.count {
    font-size: 75px;
    /* margin-top: -18px; */
    font-weight: 700;
    font-family: Inter;
    color: #fff;
}
.footer {
    background: #fcfbff;
    border-top: 1px solid #d9d9d9;
    padding: 17px 0;
    .footer-nav {
        display: flex;
        justify-content: center;
        align-items: center;
        .footer-list-wrapper {
            display: flex;
            margin-bottom: 0;
            flex-wrap: wrap;
            justify-content: center;
            .list-item, .list-item a{
                list-style: none;
                padding: 10px;
                font-optical-sizing: auto;
                font-weight: 400;
                font-style: normal;
                font-size: 15px;
                color: var(--color-dark-blue);
            }
        }
        .copyright {
            font-weight: 400;
            font-style: normal;
            font-size: 14px;
            color: #000;
            padding: 10px;
        }
    }
}


.progress-bar {
  position: relative;
  width: 100%;
  height: 12px;
  border-radius: 10px;
  background-color: #1e0080; /* dark blue background */
  margin: 15px 0;
  overflow: hidden;
  display: flex;
  flex-direction: row;
}

.bar {
  height: 100%;
}

.bar.super {
  background-color: #f11000;
  width: 0%;
}

.bar.critical {
  background-color: #d3be00;
  width: 0%;
}

.bar.normal {
  background-color: #1eb47c;
  width: 0%;
}

.bar.remaining {
  background-color: transparent;
  flex-grow: 1;
}

.legend {
  display: flex;
  gap: 20px;
  align-items: center;
  font-size: 13px;
  margin-bottom: 10px;
}
.legend-box {
    display: flex;
    align-items: center;
}
.dot {
  width: 18px;
  height: 18px;
  border-radius: 5px;
  display: inline-block;
  margin-right: 5px;
}
.progress-count {
    font-size: 13px;
    line-height: 19.36px;
    font-weight: 400;
    margin: 0;
}

.super { background-color: #f11000; }
.critical { background-color: #d3be00; }
.normal { background-color: #1eb47c; }

/* Responsive layout */
@media screen and (max-width: 476.98px) {
    .msg-wrapper {
        .msg-box {
            width: 200px;
            svg {
                width: 20px;
            }
            .content {
                font-size: 14px;
            }
        }
    }
}
@media screen and (max-width: 767.98px) {
    .upcoming-details-head {
        margin-bottom: 40px;
        display: flex;
    }
    .file-detail-wrapper {
        .document-detail {
            .content { 
                margin-bottom: 22px;
                margin-top: 0;
            }
        }
        .client-detail {
            .client-detail-box {
                margin-top: 10px;
                margin-bottom: 20px;
                justify-content: space-between;
                svg {
                    width: 80px;
                }
            }
            .view-all {
                bottom: 18px;
            }
        }
        .to-do {
            .to-do-list {
                margin: 0 0 20px;
            }
            .commonButton {
                position: absolute;
                bottom: 14px;
            }
        }
        .all-user-details {
            display: flex;
            justify-content: space-around;
            padding-bottom: 20px;
            .separator {
                width: 0;
                margin: 0;
            }
            .all-user-wrapper {
                .all-user-box {
                    .all-user-count {
                        margin-bottom: 10px;
                    }
                }
            }
            .invoice-wrapper {
                .invoice-inner-section {
                    display: block;
                    margin: 10px 0;
                    .count {
                        font-size: 55px;
                    }

                }
            }
        }
        .upcoming-todo {
            padding-left: calc(var(--bs-gutter-x) * .5);
            .upcoming-todo-wrapper {
                .upcoming-todo-view-box {
                    padding: 8px 50px 0;
                }
            }
        }
        .calendar-view {
            width: 97%;
             .calendar {
                thead {
                    th {
                        padding: 0;
                    }
                }
             }
        }
    }
}
@media screen and (max-width: 980.98px) {
    .commonButton {
        min-height: 30px;
        min-width: 85px;
    }
    .document-detail svg {
        width: 50px;
        height: 80px;
    }
    .count {
        font-size: 50px;
    }
    .heading {
        font-size: 18px;
    }
    .recent-file-activity-head svg {
        width: 52px;
        height: 50px;
    }
    .all-user-details {
        svg{
            width: 90px;
        }
    }
    .upcoming-todo-head {
        .heading {
            font-size: 27px;
        }
    }
}
</style>

    <div class="container-fluid mt-2 msg-wrapper">
        <div class="row common-dark-bg align-items-center">
            <div class="msg-box"><svg width="30" height="30" viewBox="0 0 30 30" fill="none"
                    xmlns="http://www.w3.org/2000/svg">
                    <path
                        d="M8.67637 12.7031C8.50204 12.529 8.36374 12.3222 8.26938 12.0946C8.17502 11.867 8.12646 11.623 8.12646 11.3766C8.12646 11.1302 8.17502 10.8862 8.26938 10.6586C8.36374 10.4309 8.50204 10.2242 8.67637 10.05L14.6436 4.08751C14.9055 3.82527 15.2393 3.64656 15.6028 3.57394C15.9662 3.50132 16.3431 3.53806 16.6857 3.67951C17.0283 3.82097 17.3213 4.06079 17.5276 4.36869C17.734 4.67658 17.8445 5.03873 17.8451 5.40939C17.8446 5.59505 17.8178 5.7797 17.7654 5.95783C17.7654 6.0047 17.7326 6.05158 17.7139 6.10314C17.6191 6.33486 17.4788 6.54525 17.3014 6.72189L11.3295 12.7031C11.1554 12.8775 10.9486 13.0158 10.7209 13.1101C10.4933 13.2045 10.2493 13.253 10.0029 13.253C9.75653 13.253 9.51254 13.2045 9.28492 13.1101C9.0573 13.0158 8.8505 12.8775 8.67637 12.7031ZM14.7748 16.5469L3.7498 27.5578C3.61871 27.6881 3.45202 27.7768 3.27068 27.8127C3.08934 27.8485 2.90145 27.8299 2.73063 27.7593C2.55981 27.6887 2.41368 27.5691 2.31061 27.4157C2.20755 27.2622 2.15214 27.0817 2.15137 26.8969C2.15981 26.6515 2.26415 26.4193 2.44199 26.25L13.4623 15.2156C13.97 15.5842 14.4135 16.034 14.7748 16.5469ZM16.6357 18.0047L16.5701 18.075C16.2407 16.977 15.6444 15.9777 14.8347 15.1663C14.0249 14.3549 13.0268 13.7567 11.9295 13.425L11.9951 13.3641L17.9576 7.40158C18.0045 7.3547 18.0514 7.30314 18.0936 7.25158C18.4092 8.3594 19.0024 9.36834 19.8169 10.1829C20.6315 10.9974 21.6404 11.5906 22.7482 11.9063L22.5982 12.0422L16.6357 18.0047ZM26.4654 14.0297C26.465 14.2763 26.4159 14.5205 26.321 14.7481C26.2261 14.9757 26.0872 15.1824 25.9123 15.3563L19.9498 21.3235C19.7757 21.4978 19.5689 21.6361 19.3413 21.7304C19.1136 21.8248 18.8696 21.8734 18.6232 21.8734C18.3768 21.8734 18.1329 21.8248 17.9052 21.7304C17.6776 21.6361 17.4708 21.4978 17.2967 21.3235C17.1226 21.1492 16.9846 20.9423 16.8905 20.7147C16.7964 20.4871 16.748 20.2432 16.7482 19.9969C16.7482 19.7978 16.7798 19.6 16.842 19.4109C16.8524 19.3743 16.8649 19.3383 16.8795 19.3031C16.9707 19.0643 17.1131 18.8483 17.2967 18.6703L23.2639 12.7031C23.4463 12.5217 23.6652 12.381 23.9061 12.2906C23.9467 12.2724 23.9891 12.2583 24.0326 12.2484C24.2172 12.1881 24.4103 12.158 24.6045 12.1594C25.1018 12.1594 25.5787 12.3569 25.9303 12.7086C26.282 13.0602 26.4795 13.5371 26.4795 14.0344L26.4654 14.0297ZM27.1873 25.7813H15.9373C15.5643 25.7813 15.2067 25.9294 14.9429 26.1931C14.6792 26.4569 14.5311 26.8146 14.5311 27.1875C14.5311 27.5605 14.6792 27.9182 14.9429 28.1819C15.2067 28.4456 15.5643 28.5938 15.9373 28.5938H27.1873C27.5603 28.5938 27.918 28.4456 28.1817 28.1819C28.4454 27.9182 28.5936 27.5605 28.5936 27.1875C28.5936 26.8146 28.4454 26.4569 28.1817 26.1931C27.918 25.9294 27.5603 25.7813 27.1873 25.7813Z"
                        fill="#1D0093"></path>
                </svg>
                <span class="content">Important Notice</span>
            </div>
            <div class="msg-slider">
                <div class="marquee-wrapper">
                    <marquee class="marquee">
                        <div class="marquee-content">
                            <span class="head">| December 24, 2025:</span>
                            <span class="para"> PFL (RJ) &nbsp;</span>
                            <span class="head"> Client Name :</span>
                            <span class="para"> Chart Branch Press |</span>
                        </div>
                        <!-- Duplicate for seamless looping -->
                        <div class="marquee-content">
                            <span class="head">| December 24, 2025:</span>
                            <span class="para"> PFL (RJ)</span>
                            <span class="head"> Client Name :</span>
                            <span class="para"> HP|</span>
                        </div>
                    </marquee>
                </div>

            </div>
        </div>
    </div>
    <section class="file-detail">
         <div style="height: 40px;"></div>
        <div class="file-detail-wrapper">
            <div class="row">
                <div class="col-md-9">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <a class="" href="#">
                                <div class="total-active-file">
                                    <div class="active-count-box">
                                        <p class="active-count-heading heading">Total <br>Files</p>
                                        <p class="active-count count" id="totalActive"></p>
                                    </div>
                                    <div class="progress-bar">
                                        <div class="bar super"></div>
                                        <div class="bar critical"></div>
                                        <div class="bar normal"></div>
                                        <div class="bar remaining"></div>
                                    </div>

                                    <div class="legend row">
                                        <div class="col-md-4">
                                            <div class="legend-box">
                                                <span class="dot super"></span>
                                                <p class="progress-count"><span id="superText">5</span> Super Critical</p>
                                                
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="legend-box">
                                                <span class="dot critical"></span>
                                                <p class="progress-count"><span id="criticalText">8</span> Critical Files</p>
                                            </div>
                                        </div>
                                        <div class="col-md-4">
                                            <div class="legend-box">
                                                <span class="dot normal"></span>
                                                <p class="progress-count"><span id="normalText">7</span> Normal Files</p>
                                            </div>
                                        </div>
                                    </div>
                                  <!--   <div class="d-flex pt-4 file-status">
                                        <p class="file-status-heading">Archived files
                                            <span class="file-status-count">:135</span>
                                        </p>
                                        <p class="file-status-heading">Closed files
                                            <span class="file-status-count">:71</span>
                                        </p>
                                    </div> -->
                                </div>
                            </a>
                        </div>
                      <div class="col-md-3 p-lg-0 mb-3">
						    <div class="upcoming-details">
						        <div class="upcoming-details-head">
						            <h2 class="heading">Pending Files</h2>
						              <svg width="60" height="60" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
						                <path d="M12 22C6.477 22 2 17.523 2 12S6.477 2 12 2s10 4.477 10 10-4.477 10-10 10z" fill="white" opacity="0.2"/>
						                <path d="M12 6v6l4 2" stroke="white" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
						                <path d="M12 22C6.477 22 2 17.523 2 12S6.477 2 12 2s10 4.477 10 10-4.477 10-10 10z" stroke="white" stroke-width="2"/>
							          </svg>
						        </div>
						
						         <p class=" mt-0 doc-count count" id="pendingFilesCount">243</p>
						
						        <p class="upcoming-details-content">Pending Files</p>
						    </div>
					</div>
                        <div class="col-md-3 mb-3">
                            <div class="document-detail">
                                <h2 class="heading">Total Documents</h2>
                                <div class="content">
                                    <svg width="106" height="107" viewBox="0 0 106 107" fill="none"
                                        xmlns="http://www.w3.org/2000/svg">
                                        <path
                                            d="M69.5625 7.125H23.1875C20.5519 7.125 18.0243 8.17198 16.1606 10.0356C14.297 11.8993 13.25 14.4269 13.25 17.0625V76.6875C13.25 79.3231 14.297 81.8507 16.1606 83.7144C18.0243 85.578 20.5519 86.625 23.1875 86.625H26.5V89.9375C26.5 92.5731 27.547 95.1007 29.4106 96.9644C31.2743 98.828 33.8019 99.875 36.4375 99.875H69.5625C69.9985 99.8775 70.4306 99.794 70.8342 99.6291C71.2378 99.4643 71.6049 99.2214 71.9144 98.9144L91.7894 79.0394C92.0964 78.7299 92.3393 78.3628 92.5041 77.9592C92.669 77.5556 92.7525 77.1235 92.75 76.6875V30.3125C92.75 27.6769 91.703 25.1493 89.8394 23.2856C87.9757 21.422 85.4481 20.375 82.8125 20.375H79.5V17.0625C79.5 14.4269 78.453 11.8993 76.5894 10.0356C74.7257 8.17198 72.1981 7.125 69.5625 7.125ZM36.4375 20.375C33.8019 20.375 31.2743 21.422 29.4106 23.2856C27.547 25.1493 26.5 27.6769 26.5 30.3125V80H23.1875C22.309 80 21.4664 79.651 20.8452 79.0298C20.224 78.4086 19.875 77.566 19.875 76.6875V17.0625C19.875 16.184 20.224 15.3414 20.8452 14.7202C21.4664 14.099 22.309 13.75 23.1875 13.75H69.5625C70.441 13.75 71.2836 14.099 71.9048 14.7202C72.526 15.3414 72.875 16.184 72.875 17.0625V20.375H36.4375ZM81.4544 80L72.875 88.6125V83.3125C72.875 82.434 73.224 81.5914 73.8452 80.9702C74.4664 80.349 75.309 80 76.1875 80H81.4544Z"
                                            fill="#7755FF"></path>
                                    </svg>
                                    <p class=" mt-0 doc-count count" id="totalDoc"></p>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <div class="recent-file-activity h-100">
                                <div class="d-flex recent-file-activity-head">
                                    <div>
                                        <p class="heading">Recent File Activities</p>
                                        <div class="activity-info">
                                            <p class="info-time"></p>
                                            <p class="info-user">By:
                                                <span class="text-capitalize info-username"></span>
                                            </p>
                                        </div>
                                    </div>
                                    <div>
                                        <svg width="100" height="87" viewBox="0 0 100 87" fill="none"
                                            xmlns="http://www.w3.org/2000/svg">
                                            <g clip-path="url(#clip0_204_1388)">
                                                <path
                                                    d="M56.513 0C36.402 0 19.4755 13.7527 14.5313 32.3372L5.98782 15.2317L0 18.2298L15.1736 48.5862L45.1395 26.1L41.1253 20.7462L20.4389 36.2656C22.1206 27.9313 26.6305 20.4345 33.2047 15.0451C39.7788 9.65565 48.0131 6.7048 56.513 6.69231C76.8047 6.69231 93.3097 23.2022 93.3097 43.5C93.3097 63.7978 76.8047 80.3077 56.513 80.3077V87C80.4911 87 100 67.4852 100 43.5C100 19.5148 80.4911 0 56.513 0Z"
                                                    fill="white"></path>
                                                <path
                                                    d="M53.168 23.4231V45.2935L74.7308 59.6686L78.4439 54.1006L59.8583 41.7065V23.4231H53.168Z"
                                                    fill="white"></path>
                                            </g>
                                            <defs>
                                                <clipPath id="clip0_204_1388">
                                                    <rect width="100" height="87" fill="white"></rect>
                                                </clipPath>
                                            </defs>
                                        </svg>
                                    </div>
                                </div>
                                <span class="recent-file-activity-sub-heading">File</span>
                                <p class="text-uppercase recent-file-activity-para"></p>
                                <div class="recent-file-activity-info">
                                    <p class="recent-file-activity-info-heading">Status:
                                        <span class="text-capitalize recent-file-activity-info-content">
                                            <!-- --></span>
                                    </p>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3 p-lg-0 mb-3">
                            <div class="client-detail">
                                <h2 class="client-detial-heading heading">Approved Files</h2>
                                <div class="client-detail-box">
                                  <svg width="106" height="107" viewBox="0 0 106 107" fill="none" xmlns="http://www.w3.org/2000/svg">
									  <circle cx="53" cy="53.5" r="50" stroke="#7755FF" stroke-width="6" fill="none"/>
									  <path d="M35 55L48 68L75 41" stroke="#7755FF" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/>
								  </svg>
                                    <p class=" mt-0 client-detail-count count" id="approvedCount"></p>
                                </div>
                            </div>
                        </div>
		                  <div class="col-md-3 mb-3">
						    <div class="to-do">
						        <div class="to-do-head">
						            <h2 class="to-do-heading heading">Rejected Files</h2>
						           <svg width="44" height="44" viewBox="0 0 44 44" fill="none" xmlns="http://www.w3.org/2000/svg">
									    <circle cx="22" cy="22" r="20" stroke="white" stroke-width="4" fill="none"/>
									    <path d="M14 14L30 30M30 14L14 30" stroke="white" stroke-width="5" stroke-linecap="round"/>
									</svg>
						        </div>
						        <div class="to-do-list">
						            <div class="to-do-item-box">
						                 <p class=" mt-0 client-detail-count count" id="rejectedCount">98</p>
						            </div>
						        </div>
						    </div>
						</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="all-user-details">
                        <div class="all-user-wrapper">
                            <p class="heading">All Users</p>
                            <div class="all-user-box">
                                <svg width="135" height="66" viewBox="0 0 135 66" fill="none"
                                    xmlns="http://www.w3.org/2000/svg">
                                    <g clip-path="url(#clip0_207_1546)">
                                        <path
                                            d="M67.5 27.9548C72.9844 27.9548 78.0469 19.1257 78.0469 11.9784C78.0469 5.04123 73.4062 -0.424393 67.5 -0.424393C61.5937 -0.424393 56.9531 5.04123 56.9531 11.9784C56.9531 19.1257 62.0156 27.9548 67.5 27.9548ZM35.4375 42.0393C35.4375 38.0452 37.3359 34.2613 40.2891 31.9489L31.0078 29.6365C31.0078 29.6365 24.6797 35.5226 23.625 35.5226C22.5703 35.5226 15.1875 29.6365 15.1875 29.6365L4.42969 32.5796C1.6875 33.2102 0 35.943 0 38.8861V63.6916C0 65.1631 1.05469 66.4244 2.32031 66.4244H35.4375V42.0393ZM23.625 25.4322C27.8437 25.4322 32.2734 18.4951 32.2734 12.1886C32.2734 6.51275 28.4766 1.88799 23.625 1.88799C18.7734 1.88799 14.9766 6.51275 14.9766 12.1886C14.9766 18.4951 19.6172 25.4322 23.625 25.4322ZM111.375 26.9037C115.594 26.9037 120.023 19.9666 120.023 13.6601C120.023 7.98426 116.227 3.3595 111.375 3.3595C106.523 3.3595 102.727 7.98426 102.727 13.6601C102.516 19.9666 107.156 26.9037 111.375 26.9037ZM94.7109 42.2495C94.7109 38.6758 92.3906 35.5226 89.2265 34.6817L75.5156 31.3183C75.5156 31.3183 68.3437 39.3065 67.5 39.5167C66.4453 39.5167 58.0078 31.3183 58.0078 31.3183L45.5625 34.6817C42.3984 35.5226 40.0781 38.6758 40.0781 42.0393V66.4244H94.5V42.2495H94.7109ZM130.359 34.0511L118.547 31.1081C118.547 31.1081 112.219 36.9941 111.164 36.9941C110.109 36.9941 102.727 31.1081 102.727 31.1081L95.5547 33C97.875 35.3124 99.3515 38.4656 99.3515 42.0393V66.2142H134.578C134.789 65.7938 134.789 65.3733 134.789 64.9529V40.3576C135 37.4146 133.102 34.6817 130.359 34.0511Z"
                                            fill="white"></path>
                                    </g>
                                    <defs>
                                        <clipPath id="clip0_207_1546">
                                            <rect width="135" height="66" fill="white"></rect>
                                        </clipPath>
                                    </defs>
                                </svg>
                                <p class="all-user-count count">24</p>
                            </div>
                            <a class="commonButton pt-2" type="button" href="/management/team_members">View
                                All</a>
                        </div>
                        <hr class="separator">
                        <div class="invoice-wrapper">
                            <h2 class="heading">Invoices</h2>
                            <div class="invoice-inner-section">
                                <svg width="106" height="106" viewBox="0 0 106 106" fill="none"
                                    xmlns="http://www.w3.org/2000/svg">
                                    <path
                                        d="M92.75 6.625C90.9929 6.625 89.3078 7.32299 88.0654 8.56542C86.823 9.80785 86.125 11.4929 86.125 13.25V19.875H99.375V13.25C99.375 11.4929 98.677 9.80785 97.4346 8.56542C96.1922 7.32299 94.5071 6.625 92.75 6.625Z"
                                        fill="white"></path>
                                    <path fill-rule="evenodd" clip-rule="evenodd"
                                        d="M9.21222 4.79555C10.8688 3.13898 13.1156 2.20833 15.4583 2.20833H90.5417C88.1989 2.20833 85.9521 3.13898 84.2956 4.79555C82.639 6.45212 81.7083 8.69891 81.7083 11.0417V103.792H6.625V11.0417C6.625 8.69891 7.55565 6.45212 9.21222 4.79555ZM19.875 92.75H68.4583C69.044 92.75 69.6057 92.5173 70.0199 92.1032C70.434 91.689 70.6667 91.1273 70.6667 90.5416C70.6667 89.956 70.434 89.3943 70.0199 88.9801C69.6057 88.566 69.044 88.3333 68.4583 88.3333H19.875C19.2893 88.3333 18.7276 88.566 18.3135 88.9801C17.8993 89.3943 17.6667 89.956 17.6667 90.5416C17.6667 91.1273 17.8993 91.689 18.3135 92.1032C18.7276 92.5173 19.2893 92.75 19.875 92.75ZM19.875 81.7083H68.4583C69.044 81.7083 69.6057 81.4757 70.0199 81.0615C70.434 80.6474 70.6667 80.0857 70.6667 79.5C70.6667 78.9143 70.434 78.3526 70.0199 77.9385C69.6057 77.5243 69.044 77.2917 68.4583 77.2917H19.875C19.2893 77.2917 18.7276 77.5243 18.3135 77.9385C17.8993 78.3526 17.6667 78.9143 17.6667 79.5C17.6667 80.0857 17.8993 80.6474 18.3135 81.0615C18.7276 81.4757 19.2893 81.7083 19.875 81.7083ZM19.875 70.6667H68.4583C69.044 70.6667 69.6057 70.434 70.0199 70.0198C70.434 69.6057 70.6667 69.044 70.6667 68.4583C70.6667 67.8726 70.434 67.3109 70.0199 66.8968C69.6057 66.4826 69.044 66.25 68.4583 66.25H19.875C19.2893 66.25 18.7276 66.4826 18.3135 66.8968C17.8993 67.3109 17.6667 67.8726 17.6667 68.4583C17.6667 69.044 17.8993 69.6057 18.3135 70.0198C18.7276 70.434 19.2893 70.6667 19.875 70.6667ZM51.6331 35.0558L52.6811 31.1883H48.4874C48.3019 30.0843 47.9432 29.0805 47.4112 28.1769C47.3198 28.0197 47.223 27.8665 47.121 27.7173L51.6331 27.7341L52.7107 23.8075H37.5948H36.8272H33.1958L32.0444 28.3688H37.5948C39.5433 28.3688 40.9604 28.8264 41.8461 29.7416C42.2526 30.1617 42.5658 30.6439 42.7857 31.1883H33.1073L32.0444 35.0558H42.9365C42.8331 35.3906 42.696 35.7055 42.5252 36.0005C42.102 36.7386 41.4771 37.3143 40.6504 37.7277C39.8336 38.1311 38.8151 38.3329 37.5948 38.3329H32.4873L32.502 41.61L42.8352 54.0392H48.9907V53.7735L39.6614 42.3333L39.8385 42.2742C41.9249 41.9987 43.6126 41.4476 44.9018 40.6209C46.1909 39.7943 47.1357 38.7364 47.736 37.4472C48.0801 36.7083 48.3256 35.9111 48.4724 35.0558H51.6331Z"
                                        fill="white"></path>
                                </svg>
                                <p class="count">00</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>