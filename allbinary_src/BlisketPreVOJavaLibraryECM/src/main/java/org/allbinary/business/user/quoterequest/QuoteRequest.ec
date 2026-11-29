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
// package org.allbinary.business.user.quoterequest
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "LogUtil"
import "CommonStrings"
import "QuoteRequestData"
import "QuoteRequestIdGenerator"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "HttpServletRequest"
import "UserData"
import "HashMap"
import "AbSqlData"
import "StringMaker"
import "BasicArrayListD"
import "BasicArrayList"
import "Calendar"
import "StdUtil"
import "EntryData"
import "StringUtil"

public class QuoteRequest : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   JString id;
   JString userName;
   JString projectInfo;
   JString userComments;
   JString budget;
   JString timeFrame;
   JString comments;

   void jfields_QuoteRequest()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   QuoteRequest jinit_QuoteRequest_2(JString userName, HttpServletRequest request)
   {
      QuoteRequestIdGenerator jtemp1;
      LogConfigTypeFactory jtemp2;
      jinit_JObject_0();
      jfields_QuoteRequest();
      {
        QuoteRequestData quoteRequestData;
        quoteRequestData = QuoteRequestData_getInstance();
        jtemp1 = (QuoteRequestIdGenerator { }).jinit_QuoteRequestIdGenerator_0();
        this.id = jtemp1.getNext();
        this.setUserName(userName);
        this.setProjectInfo(((JString)(request.getParameter(quoteRequestData.PROJECT_INFO))));
        this.setUserComments(((JString)(request.getParameter(quoteRequestData.CUSTOMER_COMMENTS))));
        this.setBudget(((JString)(request.getParameter(quoteRequestData.BUDGET))));
        this.setTimeFrame(((JString)(request.getParameter(quoteRequestData.TIMEFRAME))));
        this.setComments(((JString)(request.getParameter(quoteRequestData.COMMENTS))));
        jtemp2 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.TAGHELPER)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Created with: ")), JR_ofObject(this.toHashMap())), this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   QuoteRequest jinit_QuoteRequest_1(HashMap hashMap)
   {
      LogConfigTypeFactory jtemp3;
      jinit_JObject_0();
      jfields_QuoteRequest();
      {
        QuoteRequestData quoteRequestData;
        quoteRequestData = QuoteRequestData_getInstance();
        this.id = ((JString)(hashMap.get_(quoteRequestData.ID)));
        this.setUserName(((JString)(hashMap.get_((UserData_jclinit(), UserData_USERNAME)))));
        this.setProjectInfo(((JString)(hashMap.get_(quoteRequestData.PROJECT_INFO))));
        this.setUserComments(((JString)(hashMap.get_(quoteRequestData.CUSTOMER_COMMENTS))));
        this.setBudget(((JString)(hashMap.get_(quoteRequestData.BUDGET))));
        this.setTimeFrame(((JString)(hashMap.get_(quoteRequestData.TIMEFRAME))));
        this.setComments(((JString)(hashMap.get_(quoteRequestData.COMMENTS))));
        jtemp3 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.TAGHELPER)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Created with: ")), JR_ofObject(this.toHashMap())), this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Boolean valid;
            valid = true;
            if (this.userName == null || this.userName.length() < 4 || this.userName.length() > 250) {
                valid = false;
            }
            if (this.projectInfo == null || this.projectInfo.length() < 0 || this.projectInfo.length() > (AbSqlData_jclinit(), AbSqlData_MAXBLOB)) {
                valid = false;
            }
            if (this.userComments == null || this.userComments.length() < 0 || this.userComments.length() > (AbSqlData_jclinit(), AbSqlData_MAXBLOB)) {
                valid = false;
            }
            if (this.budget == null || this.budget.length() < 0 || this.budget.length() > (AbSqlData_jclinit(), AbSqlData_MAXBLOB)) {
                valid = false;
            }
            if (this.timeFrame == null || this.timeFrame.length() < 0 || this.timeFrame.length() > (AbSqlData_jclinit(), AbSqlData_MAXBLOB)) {
                valid = false;
            }
            if (this.comments == null || this.comments.length() < 0 || this.comments.length() > (AbSqlData_jclinit(), AbSqlData_MAXBLOB)) {
                valid = false;
            }
            { Boolean jreturnValue = valid; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLTAGSERROR)) {
                this.logUtil.put(JR_lit("Failed to validate form"), this, this.commonStrings.IS_VALID, e);
            }
            return false;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString validationInfo()
   {
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            if (this.userName == null || this.userName.length() < 4 || this.userName.length() > 250) {
                stringBuffer.append(JR_lit("Please enter a User Name with more than 4 characters.<br>"));
            }
            if (this.projectInfo == null || this.projectInfo.length() < 0 || this.projectInfo.length() > (AbSqlData_jclinit(), AbSqlData_MAXBLOB)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Please enter Project Info with less than ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXBLOB)))), JR_ofString(JR_lit(" characters.<br>"))));
            }
            if (this.userComments == null || this.userComments.length() < 0 || this.userComments.length() > (AbSqlData_jclinit(), AbSqlData_MAXBLOB)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Please enter User Comments with less than ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXBLOB)))), JR_ofString(JR_lit(" characters.<br>"))));
            }
            if (this.budget == null || this.budget.length() < 0 || this.budget.length() > (AbSqlData_jclinit(), AbSqlData_MAXBLOB)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Please enter Budget with less than ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXBLOB)))), JR_ofString(JR_lit(" characters.<br>"))));
            }
            if (this.timeFrame == null || this.timeFrame.length() < 0 || this.timeFrame.length() > (AbSqlData_jclinit(), AbSqlData_MAXBLOB)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Please enter time frame with less than ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXBLOB)))), JR_ofString(JR_lit(" characters.<br>"))));
            }
            if (this.comments == null || this.comments.length() < 0 || this.comments.length() > (AbSqlData_jclinit(), AbSqlData_MAXBLOB)) {
                stringBuffer.append(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Please enter comments with less than ")), JR_ofInt((AbSqlData_jclinit(), AbSqlData_MAXBLOB)))), JR_ofString(JR_lit(" characters.<br>"))));
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLTAGSERROR)) {
                this.logUtil.put(JR_lit("Failed to generate validation error info"), this, JR_lit("validationInfo()"), e);
            }
            return JR_lit("Error Validating Form");
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual BasicArrayList toVector()
   {
      Long jtemp6;
        BasicArrayList values;
        Calendar calendar;
        JString time;
        values = (BasicArrayListD { }).jinit_BasicArrayListD_0();
        values.add(this.id);
        values.add(this.userName);
        values.add(this.projectInfo);
        values.add(this.userComments);
        values.add(this.budget);
        values.add(this.timeFrame);
        values.add(this.comments);
        calendar = Calendar_getInstance();
        jtemp6 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
        time = JString_copy(jtemp6.toString());
        values.add(time);
        values.add(time);
        return values;
   }
   virtual HashMap toHashMap()
   {
      StdUtil jtemp7;
      Long jtemp8;
      EntryData jtemp9;
        QuoteRequestData quoteRequestData;
        HashMap values;
        Calendar calendar;
        JString time;
        quoteRequestData = QuoteRequestData_getInstance();
        jtemp7 = StdUtil_getInstance();
        values = jtemp7.createHashMap();
        values.put((UserData_jclinit(), UserData_USERNAME), this.userName);
        values.put(quoteRequestData.PROJECT_INFO, this.projectInfo);
        values.put(quoteRequestData.CUSTOMER_COMMENTS, this.userComments);
        values.put(quoteRequestData.BUDGET, this.budget);
        values.put(quoteRequestData.TIMEFRAME, this.timeFrame);
        values.put(quoteRequestData.COMMENTS, this.comments);
        calendar = Calendar_getInstance();
        jtemp8 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
        time = JString_copy(jtemp8.toString());
        jtemp9 = EntryData_getInstance();
        values.put(jtemp9.LASTMODIFIED, time);
        return values;
   }
   virtual void setUserName(JString value)
   {
        this.userName = value;
   }
   virtual void setProjectInfo(JString value)
   {
        this.projectInfo = value;
   }
   virtual void setUserComments(JString value)
   {
        this.userComments = value;
   }
   virtual void setBudget(JString value)
   {
        this.budget = value;
   }
   virtual void setTimeFrame(JString value)
   {
        this.timeFrame = value;
   }
   virtual void setComments(JString value)
   {
        StringUtil stringUtil;
        this.comments = value;
        stringUtil = StringUtil_getInstance();
        if (this.comments == null) {
            this.comments = stringUtil.EMPTY_STRING;
        }
   }
   virtual JString getUserName()
   {
        return this.userName;
   }
   virtual JString getProjectInfo()
   {
        return this.projectInfo;
   }
   virtual JString getUserComments()
   {
        return this.userComments;
   }
   virtual JString getBudget()
   {
        return this.budget;
   }
   virtual JString getTimeFrame()
   {
        return this.timeFrame;
   }
   virtual JString getComments()
   {
        return this.comments;
   }
};


void QuoteRequest_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


