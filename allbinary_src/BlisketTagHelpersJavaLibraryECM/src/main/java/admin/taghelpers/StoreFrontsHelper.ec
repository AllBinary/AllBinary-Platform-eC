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
import "BasicTable"
import "LogUtil"
import "Portion"
import "HashMap"
import "PageContext"
import "StoreFrontsEntityFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "AbSqlTableUtil"
import "CommonPhoneStrings"
import "CommonSeps"
import "BasicArrayList"
import "HtmlSelect"
import "StringUtil"
import "StoreFrontData"

public class StoreFrontsHelper : BasicTable
{
public:
   LogUtil logUtil;
   Portion portion;
   CommonPhoneStrings commonPhoneStrings;

   void jfields_StoreFrontsHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonPhoneStrings = CommonPhoneStrings_getInstance();
   }
   StoreFrontsHelper jinit_StoreFrontsHelper_2(HashMap hashMap, PageContext pageContext)
   {
      jinit_BasicTable_0();
      jfields_StoreFrontsHelper();
      {
        this.portion = (Portion { }).jinit_Portion_1(hashMap);
      }
      return this;
   }
   virtual JString drop()
   {
      StoreFrontsEntity jtemp1;
      StoreFrontsEntityFactory jtemp2;
      LogConfigTypeFactory jtemp3;
      LogConfigTypeFactory jtemp4;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString success;
            jtemp2 = StoreFrontsEntityFactory_getInstance();
            jtemp1 = jtemp2.getStoreFrontsEntityInstance();
            success = jtemp1.dropTable();
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLTAGS)) {
                this.logUtil.putF(success, this, this.commonStrings.DROP);
            }
            { JString jreturnValue = success; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to drop storefronts table");
            jtemp4 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.DROP, e);
            }
            return error;
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString create()
   {
      StoreFrontsEntity jtemp5;
      StoreFrontsEntityFactory jtemp6;
      LogConfigTypeFactory jtemp7;
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString success;
            jtemp6 = StoreFrontsEntityFactory_getInstance();
            jtemp5 = jtemp6.getStoreFrontsEntityInstance();
            success = jtemp5.createTable();
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("create()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to create new storefronts table");
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("create()"), e);
            }
            return error;
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual JString restore()
   {
      AbSqlTableUtil jtemp9;
      StoreFrontsEntityFactory jtemp10;
      LogConfigTypeFactory jtemp11;
      LogConfigTypeFactory jtemp12;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JString success;
            JString result;
            success = JR_lit("Restore Successful");
            jtemp10 = StoreFrontsEntityFactory_getInstance();
            jtemp9 = AbSqlTableUtil_getInstance();
            result = jtemp9.restoreTable(jtemp10.getStoreFrontsEntityInstance(), this.portion);
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("restore()"));
            }
            { JString jreturnValue = result; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString error;
            error = JR_lit("Failed to restore backup");
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("restore()"), e);
            }
            return error;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual JString backup()
   {
      AbSqlTableUtil jtemp13;
      StoreFrontsEntityFactory jtemp14;
      LogConfigTypeFactory jtemp15;
      LogConfigTypeFactory jtemp16;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JString success;
            JString result;
            success = JR_lit("Restore Successful");
            jtemp14 = StoreFrontsEntityFactory_getInstance();
            jtemp13 = AbSqlTableUtil_getInstance();
            result = jtemp13.backupTable(jtemp14.getStoreFrontsEntityInstance());
            jtemp15 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp15.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("backup()"));
            }
            { JString jreturnValue = result; JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            JString error;
            error = JR_lit("Failed to make backup");
            jtemp16 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp16.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("backup()"), e);
            }
            return error;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual JString generateSelect()
   {
      CommonSeps jtemp17;
      StoreFrontsEntity jtemp18;
      StoreFrontsEntityFactory jtemp19;
      StringUtil jtemp20;
      StoreFrontData jtemp21;
      StringUtil jtemp22;
      LogConfigTypeFactory jtemp23;
      LogConfigTypeFactory jtemp24;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            JString success;
            BasicArrayList storeNamesVector;
            HtmlSelect storeSelect;
            int size;
            jtemp17 = CommonSeps_getInstance();
            success = jtemp17.SPACE;
            jtemp19 = StoreFrontsEntityFactory_getInstance();
            jtemp18 = jtemp19.getStoreFrontsEntityInstance();
            storeNamesVector = jtemp18.getStoreFrontNames();
            jtemp20 = StringUtil_getInstance();
            jtemp21 = StoreFrontData_getInstance();
            jtemp22 = StringUtil_getInstance();
            storeSelect = (HtmlSelect { }).jinit_HtmlSelect_4(jtemp20.EMPTY_STRING, this.commonPhoneStrings.ONE, jtemp21.SELECTSTORENAME, jtemp22.EMPTY_STRING);
            storeSelect.addAttribute((StoreFrontsHelper_jclinit(), StoreFrontsHelper_CLASS), (StoreFrontsHelper_jclinit(), StoreFrontsHelper_TEXT));
            size = storeNamesVector.size();
            { int index; for (index = 0; index < size; index++) {
                JString storeName;
                storeName = ((JString)(storeNamesVector.get_(index)));
                storeSelect.addOption(storeName);
            } }
            success = JR_concat(JR_ofString(success), JR_ofObject(storeSelect));
            jtemp23 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp23.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("generateSelect()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry5); return jreturnValue; }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            JString error;
            error = JR_lit("Failed to generate storefronts select");
            jtemp24 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp24.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("generateSelect()"), e);
            }
            return error;
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
};

JString StoreFrontsHelper_CLASS;
JString StoreFrontsHelper_TEXT;

void StoreFrontsHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   StoreFrontsHelper_CLASS = JR_lit("class");
   
   StoreFrontsHelper_TEXT = JR_lit("text");
}


