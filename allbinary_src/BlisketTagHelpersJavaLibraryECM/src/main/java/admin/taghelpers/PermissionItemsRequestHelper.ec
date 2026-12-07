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
// package admin.taghelpers
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ModifyTable"
import "LogUtil"
import "BasicItemData"
import "HttpServletRequest"
import "HashMap"
import "PageContext"
import "EntryData"
import "PermissionItemData"
import "StdUtil"
import "Calendar"
import "BasicArrayListD"
import "BasicArrayList"
import "PermissionItemsEntityFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "CommonSeps"

public class PermissionItemsRequestHelper : ModifyTable
{
public:
   LogUtil logUtil;
   BasicItemData basicItemData;
   HttpServletRequest request;
   JString id;
   JString enabled;
   JString number;
   JString who;
   JString what;
   JString type;
   JString remoteAddr;
   JString startTime;
   JString endTime;
   JString price;
   JString timeEntered;
   JString lastModified;

   void jfields_PermissionItemsRequestHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.basicItemData = BasicItemData_getInstance();
   }
   PermissionItemsRequestHelper jinit_PermissionItemsRequestHelper_2(HashMap hashMap, PageContext pageContext)
   {
      jinit_ModifyTable_0();
      jfields_PermissionItemsRequestHelper();
      {
        this.request = ((HttpServletRequest)(pageContext.getRequest()));
        this.getFormData();
      }
      return this;
   }
   virtual void getFormData()
   {
      EntryData jtemp1;
      EntryData jtemp2;
      EntryData jtemp3;
        this.id = this.request.getParameter(this.basicItemData.ID);
        this.number = this.request.getParameter(this.basicItemData.NUMBER);
        jtemp1 = EntryData_getInstance();
        this.enabled = this.request.getParameter(jtemp1.ENABLE);
        this.who = this.request.getParameter((PermissionItemData_jclinit(), PermissionItemData_WHO));
        this.what = this.request.getParameter((PermissionItemData_jclinit(), PermissionItemData_WHAT));
        this.type = this.request.getParameter((PermissionItemData_jclinit(), PermissionItemData_TYPE));
        this.remoteAddr = this.request.getParameter((PermissionItemData_jclinit(), PermissionItemData_REMOTE_ADDR));
        this.startTime = this.request.getParameter((PermissionItemData_jclinit(), PermissionItemData_START_TIME));
        this.endTime = this.request.getParameter((PermissionItemData_jclinit(), PermissionItemData_END_TIME));
        this.price = this.request.getParameter(this.basicItemData.PRICE);
        jtemp2 = EntryData_getInstance();
        this.timeEntered = this.request.getParameter(jtemp2.TIMECREATED);
        jtemp3 = EntryData_getInstance();
        this.lastModified = this.request.getParameter(jtemp3.LASTMODIFIED);
   }
   HashMap getHashMap()
   {
      StdUtil jtemp4;
      EntryData jtemp5;
      Long jtemp6;
      EntryData jtemp7;
        HashMap values;
        Calendar calendar;
        JString time;
        jtemp4 = StdUtil_getInstance();
        values = jtemp4.createHashMap();
        values.put(this.basicItemData.ID, this.id);
        values.put(this.basicItemData.NUMBER, this.number);
        jtemp5 = EntryData_getInstance();
        values.put(jtemp5.ENABLE, this.enabled);
        values.put((PermissionItemData_jclinit(), PermissionItemData_WHO), this.who);
        values.put((PermissionItemData_jclinit(), PermissionItemData_WHAT), this.what);
        values.put((PermissionItemData_jclinit(), PermissionItemData_TYPE), this.type);
        values.put((PermissionItemData_jclinit(), PermissionItemData_REMOTE_ADDR), this.remoteAddr);
        values.put((PermissionItemData_jclinit(), PermissionItemData_START_TIME), this.startTime);
        values.put((PermissionItemData_jclinit(), PermissionItemData_END_TIME), this.endTime);
        values.put(this.basicItemData.PRICE, this.price);
        calendar = Calendar_getInstance();
        jtemp6 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
        time = JString_copy(jtemp6.toString());
        jtemp7 = EntryData_getInstance();
        values.put(jtemp7.LASTMODIFIED, time);
        return values;
   }
   virtual JString insert()
   {
      Long jtemp8;
      PermissionItemsEntity jtemp9;
      PermissionItemsEntityFactory jtemp10;
      LogConfigTypeFactory jtemp11;
      LogConfigTypeFactory jtemp12;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            Calendar calendar;
            JString time;
            BasicArrayList values;
            JString success;
            calendar = Calendar_getInstance();
            jtemp8 = (Long { }).jinit_Long_1(calendar.getTimeInMillis());
            time = JString_copy(jtemp8.toString());
            values = (BasicArrayListD { }).jinit_BasicArrayListD_0();
            values.add(this.id);
            values.add(this.number);
            values.add(this.enabled);
            values.add(this.who);
            values.add(this.what);
            values.add(this.type);
            values.add(this.remoteAddr);
            values.add(this.startTime);
            values.add(this.endTime);
            values.add(this.price);
            values.add(time);
            values.add(time);
            jtemp10 = PermissionItemsEntityFactory_getInstance();
            jtemp9 = jtemp10.getPermissionItemsEntityInstance();
            jtemp9.insert(values);
            success = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Successfully inserted ")), JR_ofString(this.id))), JR_ofString(JR_lit(" into items table")));
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("insert()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Failed to insert ")), JR_ofString(this.id))), JR_ofString(JR_lit(" into items table")));
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("inserts()"), e);
            }
            return error;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString delete_()
   {
      PermissionItemsEntity jtemp13;
      PermissionItemsEntityFactory jtemp14;
      LogConfigTypeFactory jtemp15;
      LogConfigTypeFactory jtemp16;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString success;
            jtemp14 = PermissionItemsEntityFactory_getInstance();
            jtemp13 = jtemp14.getPermissionItemsEntityInstance();
            jtemp13.delete_(this.id);
            success = JR_lit("Successfully deleted");
            jtemp15 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("delete()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to delete");
            jtemp16 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp16.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("delete()"), e);
            }
            return error;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString update()
   {
      PermissionItemsEntity jtemp17;
      PermissionItemsEntityFactory jtemp18;
      LogConfigTypeFactory jtemp19;
      StringMaker jtemp20;
      StringMaker jtemp21;
      StringMaker jtemp22;
      StringMaker jtemp23;
      CommonSeps jtemp24;
      LogConfigTypeFactory jtemp25;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JString success;
            HashMap values;
            success = JR_lit("Update Pricing Successful");
            values = this.getHashMap();
            jtemp18 = PermissionItemsEntityFactory_getInstance();
            jtemp17 = jtemp18.getPermissionItemsEntityInstance();
            jtemp17.update(values);
            jtemp19 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp19.SQLTAGS)) {
                jtemp24 = CommonSeps_getInstance();
                jtemp23 = (StringMaker { }).jinit_StringMaker_0();
                jtemp22 = jtemp23.append(this.id);
                jtemp21 = jtemp22.append(jtemp24.SPACE);
                jtemp20 = jtemp21.append(success);
                this.logUtil.putF(jtemp20.toString(), this, JR_lit("update()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString error;
            error = JR_concat(JR_ofString(JR_lit("Failed to update: ")), JR_ofString(this.id));
            jtemp25 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp25.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("update()"), e);
            }
            return error;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
};


void PermissionItemsRequestHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


