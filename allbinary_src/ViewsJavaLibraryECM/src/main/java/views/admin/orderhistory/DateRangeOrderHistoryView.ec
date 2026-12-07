/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package views.admin.orderhistory
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpStoreComponentView"
import "ValidationComponentInterface"
import "DomNodeInterface"
import "LogUtil"
import "HttpServletRequest"
import "TransformInfoInterface"
import "OrderHistoryData"
import "GLOBALS2"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "OrderData"
import "Node"
import "OrderHistoryEntityFactory"
import "BasicArrayList"
import "OrderHistory"
import "ModDomHelper"
import "Document"
import "Calendar"
import "TimeUtil"
import "StringUtil"
import "StringValidationUtil"

public class DateRangeOrderHistoryView : HttpStoreComponentView
{
public:
   LogUtil logUtil;
   JString VIEWALLORDERS;
   JString VIEWORDERSINLASTHOUR;
   JString VIEWORDERSINLASTDAY;
   JString VIEWORDERSINLASTWEEK;
   JString VIEWORDERSINLAST30DAYS;
   HttpServletRequest request;
   JString shipped;
   JString partiallyShipped;
   JString processing;
   JString preprocessing;
   JString cancelled;
   JString dateType;
   JString toDate;
   JString fromDate;
   JString fromYear;
   JString fromMonth;
   JString fromDay;
   JString fromHour;
   JString toYear;
   JString toMonth;
   JString toDay;
   JString toHour;
   JString command;
   JString ON;
   int MAXLEN;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "DomNodeInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || HttpStoreComponentView::jimplements(jname);
   }

   void jfields_DateRangeOrderHistoryView()
   {
    this.logUtil = LogUtil_getInstance();
    this.VIEWALLORDERS = JR_lit("View All");
    this.VIEWORDERSINLASTHOUR = JR_lit("Last Hour");
    this.VIEWORDERSINLASTDAY = JR_lit("Last Day");
    this.VIEWORDERSINLASTWEEK = JR_lit("Last Week");
    this.VIEWORDERSINLAST30DAYS = JR_lit("30 Days");
    this.ON = JR_lit("on");
    this.MAXLEN = 15;
   }
   DateRangeOrderHistoryView jinit_DateRangeOrderHistoryView_1(JObject transformInfoInterface)
   {
      PageContext jtemp1;
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_DateRangeOrderHistoryView();
        jtemp1 = this.getPageContext();
        this.request = ((HttpServletRequest)(jtemp1.getRequest()));
        this.getFormData();
      }
      return this;
   }
   void getFormData()
   {
        this.dateType = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_DATETYPE));
        this.preprocessing = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_PREPROCESSINGNAME));
        this.shipped = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPEDNAME));
        this.partiallyShipped = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_PARTIALLYSHIPPEDNAME));
        this.processing = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_PROCESSINGNAME));
        this.cancelled = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_CANCELLEDNAME));
        this.fromYear = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_FROMYEAR));
        this.fromMonth = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_FROMMONTH));
        this.fromDay = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_FROMDAY));
        this.fromHour = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_FROMHOUR));
        this.toYear = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_TOYEAR));
        this.toMonth = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_TOMONTH));
        this.toDay = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_TODAY));
        this.toHour = this.request.getParameter((OrderHistoryData_jclinit(), OrderHistoryData_TOHOUR));
        this.command = this.request.getParameter((GLOBALS2_jclinit(), GLOBALS2_ADMINCOMMAND));
   }
   virtual void addDomNodeInterfaces()
   {
        this.addDomNodeInterface(((JObject)(this)));
   }
   virtual JString view()
   {
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.addDomNodeInterfaces();
            { JString jreturnValue = HttpStoreComponentView::view(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual Node toXmlNode(Document document)
   {
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
      OrderHistoryEntity jtemp5;
      LogConfigTypeFactory jtemp6;
      OrderHistoryEntity jtemp7;
      LogConfigTypeFactory jtemp8;
      OrderHistoryEntity jtemp9;
      LogConfigTypeFactory jtemp10;
      OrderHistoryEntity jtemp11;
      LogConfigTypeFactory jtemp12;
      OrderHistoryEntity jtemp13;
      LogConfigTypeFactory jtemp14;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            Node node;
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.VIEW)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Attempt to View orders in (fromDate="));
                stringBuffer.append(this.fromDate);
                stringBuffer.append(JR_lit(",toDate="));
                stringBuffer.append(this.toDate);
                stringBuffer.append(JR_lit(") and status"));
                this.logUtil.putF(stringBuffer.toString(), this, JR_lit("view"));
            }
            node = document.createElement((OrderData_jclinit(), OrderData_ORDERS));
            if (this.preprocessing != null && this.preprocessing.compareTo(this.ON) == 0) {
                BasicArrayList orderHistoryVector;
                int size;
                jtemp4 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEW)) {
                    this.logUtil.putF(JR_lit("Adding Preprocessing Orders"), this, JR_lit("toXmlNode"));
                }
                jtemp5 = OrderHistoryEntityFactory_getInstance();
                orderHistoryVector = jtemp5.getOrders_3((OrderHistoryData_jclinit(), OrderHistoryData_PREPROCESSING), this.fromDate, this.toDate);
                size = orderHistoryVector.size();
                { int index; for (index = 0; index < size; index++) {
                    OrderHistory orderHistory;
                    orderHistory = ((OrderHistory)(orderHistoryVector.get_(index)));
                    node.appendChild(orderHistory.toXmlNode(document));
                } }
            }
            if (this.shipped != null && this.shipped.compareTo(this.ON) == 0) {
                BasicArrayList orderHistoryVector;
                int size;
                jtemp6 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.VIEW)) {
                    this.logUtil.putF(JR_lit("Adding Shipped Orders"), this, JR_lit("toXmlNode"));
                }
                jtemp7 = OrderHistoryEntityFactory_getInstance();
                orderHistoryVector = jtemp7.getOrders_3((OrderHistoryData_jclinit(), OrderHistoryData_SHIPPED), this.fromDate, this.toDate);
                size = orderHistoryVector.size();
                { int index; for (index = 0; index < size; index++) {
                    OrderHistory orderHistory;
                    orderHistory = ((OrderHistory)(orderHistoryVector.get_(index)));
                    node.appendChild(orderHistory.toXmlNode(document));
                } }
            }
            if (this.partiallyShipped != null && this.partiallyShipped.compareTo(this.ON) == 0) {
                BasicArrayList orderHistoryVector;
                int size;
                jtemp8 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.VIEW)) {
                    this.logUtil.putF(JR_lit("Adding Partially Shipped Orders"), this, JR_lit("toDomNode"));
                }
                jtemp9 = OrderHistoryEntityFactory_getInstance();
                orderHistoryVector = jtemp9.getOrders_3((OrderHistoryData_jclinit(), OrderHistoryData_PARTIALLYSHIPPED), this.fromDate, this.toDate);
                size = orderHistoryVector.size();
                { int index; for (index = 0; index < size; index++) {
                    OrderHistory orderHistory;
                    orderHistory = ((OrderHistory)(orderHistoryVector.get_(index)));
                    node.appendChild(orderHistory.toXmlNode(document));
                } }
            }
            if (this.processing != null && this.processing.compareTo(this.ON) == 0) {
                BasicArrayList orderHistoryVector;
                int size;
                jtemp10 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.VIEW)) {
                    this.logUtil.putF(JR_lit("Adding Processing Orders"), this, JR_lit("toXmlNode"));
                }
                jtemp11 = OrderHistoryEntityFactory_getInstance();
                orderHistoryVector = jtemp11.getOrders_3((OrderHistoryData_jclinit(), OrderHistoryData_PROCESSING), this.fromDate, this.toDate);
                size = orderHistoryVector.size();
                { int index; for (index = 0; index < size; index++) {
                    OrderHistory orderHistory;
                    orderHistory = ((OrderHistory)(orderHistoryVector.get_(index)));
                    node.appendChild(orderHistory.toXmlNode(document));
                } }
            }
            if (this.cancelled != null && this.cancelled.compareTo(this.ON) == 0) {
                BasicArrayList orderHistoryVector;
                int size;
                jtemp12 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.VIEW)) {
                    this.logUtil.putF(JR_lit("Adding Cancelled Orders"), this, JR_lit("view"));
                }
                jtemp13 = OrderHistoryEntityFactory_getInstance();
                orderHistoryVector = jtemp13.getOrders_3((OrderHistoryData_jclinit(), OrderHistoryData_CANCELLED), this.fromDate, this.toDate);
                size = orderHistoryVector.size();
                { int index; for (index = 0; index < size; index++) {
                    OrderHistory orderHistory;
                    orderHistory = ((OrderHistory)(orderHistoryVector.get_(index)));
                    node.appendChild(orderHistory.toXmlNode(document));
                } }
            }
            node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (OrderHistoryData_jclinit(), OrderHistoryData_PREPROCESSINGNAME), (OrderHistoryData_jclinit(), OrderHistoryData_PREPROCESSING)));
            node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (OrderHistoryData_jclinit(), OrderHistoryData_PROCESSINGNAME), (OrderHistoryData_jclinit(), OrderHistoryData_PROCESSING)));
            node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (OrderHistoryData_jclinit(), OrderHistoryData_CANCELLEDNAME), (OrderHistoryData_jclinit(), OrderHistoryData_CANCELLED)));
            node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (OrderHistoryData_jclinit(), OrderHistoryData_PARTIALLYSHIPPEDNAME), (OrderHistoryData_jclinit(), OrderHistoryData_PARTIALLYSHIPPED)));
            node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (OrderHistoryData_jclinit(), OrderHistoryData_SHIPPEDNAME), (OrderHistoryData_jclinit(), OrderHistoryData_SHIPPED)));
            node.appendChild(ModDomHelper_createNameValueNodes_3_DocumentStringString(document, (GLOBALS2_jclinit(), GLOBALS2_VIEWNAME), (GLOBALS2_jclinit(), GLOBALS2_VIEW)));
            { Node jreturnValue = node; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp14 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.XSLLOGGINGERROR)) {
                this.logUtil.put(this.commonStrings.FAILURE, this, JR_lit("toXmlNode"), e);
            }
            return null;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual Boolean isValid()
   {
      TimeUtil jtemp15;
      Long jtemp16;
      TimeUtil jtemp17;
      Long jtemp18;
      StringUtil jtemp19;
      Long jtemp20;
      Long jtemp21;
      Long jtemp22;
      Long jtemp23;
      Long jtemp24;
      Long jtemp25;
      Long jtemp26;
      Long jtemp27;
      StringValidationUtil jtemp28;
      StringValidationUtil jtemp29;
      LogConfigTypeFactory jtemp30;
      LogConfigTypeFactory jtemp31;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            Boolean isValid;
            isValid = true;
            if (this.dateType == null || (this.dateType.compareTo((OrderHistoryData_jclinit(), OrderHistoryData_TYPELONG)) != 0 && this.dateType.compareTo((OrderHistoryData_jclinit(), OrderHistoryData_TYPECAESAR)) != 0)) {
                isValid = false;
            }
            if (this.dateType != null) {
                if (this.dateType.compareTo((OrderHistoryData_jclinit(), OrderHistoryData_TYPELONG)) == 0) {
                    Calendar calendar;
                    int64 currentTime;
                    JString rangeDate;
                    int64 rangeDateLong;
                    JString time;
                    calendar = Calendar_getInstance();
                    currentTime = calendar.getTimeInMillis();
                    jtemp19 = StringUtil_getInstance();
                    rangeDate = jtemp19.EMPTY_STRING;
                    if (this.command.compareTo(this.VIEWORDERSINLASTHOUR) == 0) {
                        int64 oneHour;
                        oneHour = 60LL * 60LL * 1000LL;
                        jtemp24 = (Long { }).jinit_Long_1(oneHour);
                        rangeDate = jtemp24.toString();
                    } else if (this.command.compareTo(this.VIEWORDERSINLASTDAY) == 0) {
                        int64 oneDay;
                        oneDay = 24LL * 60LL * 60LL * 1000LL;
                        jtemp23 = (Long { }).jinit_Long_1(oneDay);
                        rangeDate = jtemp23.toString();
                    } else if (this.command.compareTo(this.VIEWORDERSINLASTWEEK) == 0) {
                        int64 oneWeek;
                        oneWeek = 7LL * 24LL * 60LL * 60LL * 1000LL;
                        jtemp22 = (Long { }).jinit_Long_1(oneWeek);
                        rangeDate = jtemp22.toString();
                    } else if (this.command.compareTo(this.VIEWORDERSINLAST30DAYS) == 0) {
                        int64 thirtyDays;
                        thirtyDays = 30LL * 24LL * 60LL * 60LL * 1000LL;
                        jtemp21 = (Long { }).jinit_Long_1(thirtyDays);
                        rangeDate = jtemp21.toString();
                    } else if (this.command.compareTo(this.VIEWALLORDERS) == 0) {
                        jtemp20 = (Long { }).jinit_Long_1(currentTime);
                        rangeDate = jtemp20.toString();
                    }
                    jtemp25 = (Long { }).jinit_Long_1_String(rangeDate);
                    rangeDateLong = jtemp25.longValue();
                    jtemp26 = (Long { }).jinit_Long_1(currentTime - rangeDateLong);
                    this.fromDate = jtemp26.toString();
                    jtemp27 = (Long { }).jinit_Long_1(currentTime);
                    time = JString_copy(jtemp27.toString());
                    this.toDate = time;
                } else if (this.dateType.compareTo((OrderHistoryData_jclinit(), OrderHistoryData_TYPECAESAR)) == 0) {
                    Calendar calendar;
                    calendar = Calendar_getInstance();
                    jtemp15 = TimeUtil_getInstance();
                    jtemp15.setCalendar(calendar, this.fromYear, this.fromMonth, this.fromDay, this.fromHour);
                    jtemp16 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
                    this.fromDate = jtemp16.toString();
                    jtemp17 = TimeUtil_getInstance();
                    jtemp17.setCalendar(calendar, this.toYear, this.toMonth, this.toDay, this.toHour);
                    jtemp18 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
                    this.toDate = jtemp18.toString();
                }
                jtemp28 = StringValidationUtil_getInstance();
                if (jtemp28.isEmpty(this.toDate) || this.toDate.length() > this.MAXLEN) {
                    isValid = false;
                }
                jtemp29 = StringValidationUtil_getInstance();
                if (jtemp29.isEmpty(this.fromDate) || this.fromDate.length() > this.MAXLEN) {
                    isValid = false;
                }
            }
            jtemp30 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp30.VIEW)) {
                StringMaker stringBuffer;
                stringBuffer = (StringMaker { }).jinit_StringMaker_0();
                stringBuffer.append(JR_lit("Attempt to View orders in (fromDate="));
                stringBuffer.append(this.fromDate);
                stringBuffer.append(JR_lit(",toDate="));
                stringBuffer.append(this.toDate);
                stringBuffer.append(JR_lit(")"));
                this.logUtil.putF(stringBuffer.toString(), this, this.commonStrings.IS_VALID);
            }
            { Boolean jreturnValue = isValid; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            jtemp31 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp31.VIEW)) {
                this.logUtil.put(JR_lit("Exception in validation"), this, this.commonStrings.IS_VALID, e);
            }
            return false;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual Document toValidationInfoDoc()
   {
        return null;
   }
   virtual Node toValidationInfoNode(Document document)
   {
        return null;
   }
   virtual JString validationInfo()
   {
      StringValidationUtil jtemp32;
      StringValidationUtil jtemp33;
      LogConfigTypeFactory jtemp34;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            StringMaker result;
            result = (StringMaker { }).jinit_StringMaker_0();
            if (this.dateType == null || (this.dateType.compareTo((OrderHistoryData_jclinit(), OrderHistoryData_TYPELONG)) != 0 && this.dateType.compareTo((OrderHistoryData_jclinit(), OrderHistoryData_TYPECAESAR)) != 0)) {
                result.append(JR_lit("DATETYPE not recognized"));
            }
            jtemp32 = StringValidationUtil_getInstance();
            if (jtemp32.isEmpty(this.toDate) || this.toDate.length() > this.MAXLEN) {
                result.append(JR_lit("Invalid To Date"));
            }
            jtemp33 = StringValidationUtil_getInstance();
            if (jtemp33.isEmpty(this.fromDate) || this.fromDate.length() > this.MAXLEN) {
                result.append(JR_lit("Invalid From Date"));
            }
            { JString jreturnValue = result.toString(); JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            jtemp34 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp34.VIEWERROR)) {
                this.logUtil.put(JR_lit("Failed to generate validation error info"), this, JR_lit("validationInfo()"), e);
            }
            return JR_lit("Error Getting Validation Info");
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual JObject getTransformInfoInterface()
   {
        return HttpStoreComponentView::getTransformInfoInterface();
   }
};


void DateRangeOrderHistoryView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


