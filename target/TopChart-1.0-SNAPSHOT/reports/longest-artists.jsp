<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<html>
<head>
    <title>TOP40 - Longest artist streaks</title>
    <jsp:include page="/components/head.jsp"/>

    <style>
        #report-list .streak-date {
            flex: 0 0 120px;
            text-align: center;
            white-space: nowrap;
        }

        #report-list .streak-artist {
            flex: 1;
            min-width: 0;
            padding-left: 15px;
            box-sizing: border-box;
        }

        #report-list .streak-number {
            flex: 0 0 40px;
            box-sizing: border-box;
        }

        #report-list .streak-count {
            flex: 0 0 65px;
            box-sizing: border-box;
        }

        #report-list .streak-artist .currently-charting {
            white-space: nowrap;
        }
    </style>

    <script type="text/javascript"><%@include file="/components/artistPicker.js"%></script>

    <script type="text/javascript">
        $(document).ready(function() {
            ArtistPicker.init();
        });
    </script>
</head>
<body>
<div class="report">
    <div id="report-cap">
        <h1>Отчёты</h1>
        <div class="nav">
            <jsp:include page="../components/menu.jsp">
                <jsp:param name="active" value="none"/>
            </jsp:include>
        </div>
    </div>

    <div id="report-body">
        <div class="report-header">
            <h2>Longest artist streaks</h2>
        </div>

        <div class="report-description">
            <p>
                Артисты, которые находились в чарте
                дольше всего без перерывов.
                В первую очередь учитываются календарные недели,
                затем количество выпусков чарта подряд.
                Недели, в которые чарт не выходил,
                не прерывают серию.
            </p>
        </div>

        <div id="report-list">

            <div class="song-row">
                <div class="streak-number data-center">
                    <p style="margin-bottom:0;"><b>No</b></p>
                </div>

                <div class="streak-artist data-start">
                    <p style="margin-bottom:0;"><b>Artist</b></p>
                </div>

                <div class="streak-date data-center">
                    <p style="margin-bottom:0;"><b>From</b></p>
                </div>

                <div class="streak-date data-center">
                    <p style="margin-bottom:0;"><b>To</b></p>
                </div>

                <div class="streak-count data-center">
                    <p style="margin-bottom:0;"><b>Charts</b></p>
                </div>

                <div class="streak-count flex-end data-end">
                    <p style="margin-bottom:0;"><b>Weeks</b></p>
                </div>
            </div>

            <c:forEach items="${artists}" var="artist" varStatus="status">

                <div class="song-row">

                    <div class="streak-number i-counter">
                        <p>${status.count}</p>
                    </div>

                    <div class="streak-artist data-start">
                        <p>
                            <span class="artist-link"
                                  data-artists="<c:out value='${artist.artist}'/>"
                                  title="Open artist page"
                                  tabindex="0">
                                <c:out value="${artist.artist}"/>
                            </span>

                            <c:if test="${artist.active}">
                                <span class="currently-charting">
                                    CHARTING
                                </span>
                            </c:if>
                        </p>
                    </div>

                    <div class="streak-date data-center">
                        <p>${artist.startDate}</p>
                    </div>

                    <div class="streak-date data-center">
                        <p>${artist.endDate}</p>
                    </div>

                    <div class="streak-count data-center">
                        <p>${artist.charts}</p>
                    </div>

                    <div class="streak-count flex-end data-end">
                        <p><b>${artist.weeks}</b></p>
                    </div>

                </div>

            </c:forEach>

            <c:if test="${empty artists}">
                <p class="data-center">No data available</p>
            </c:if>

        </div>
    </div>

    <%@include file="../components/artist-picker-modal.jsp"%>
</div>

</body>
</html>