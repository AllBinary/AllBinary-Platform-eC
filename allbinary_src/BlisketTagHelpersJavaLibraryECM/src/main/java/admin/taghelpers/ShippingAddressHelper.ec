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
import "StringUtil"
import "WeblisketSession"
import "HttpServletRequest"
import "StreetAddress"
import "Portion"
import "HashMap"
import "PageContext"
import "UserData"
import "WeblisketSessionData"
import "ShippingAddressesEntity"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "AbSqlTableUtil"
import "ShippingAddressesEntityFactory"
import "BillingAddressesEntityFactory"

public class ShippingAddressHelper : BasicTable
{
public:
   LogUtil logUtil;
   StringUtil stringUtil;
   WeblisketSession weblisketSession;
   HttpServletRequest request;
   JString userName;
   StreetAddress streetAddress;
   Portion portion;

   void jfields_ShippingAddressHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.stringUtil = StringUtil_getInstance();
   }
   ShippingAddressHelper jinit_ShippingAddressHelper_2(HashMap hashMap, PageContext pageContext)
   {
      jinit_BasicTable_0();
      jfields_ShippingAddressHelper();
      {
        this.request = ((HttpServletRequest)(pageContext.getRequest()));
        this.weblisketSession = (WeblisketSession { }).jinit_WeblisketSession_2_HashMapPageContext(hashMap, pageContext);
        this.portion = (Portion { }).jinit_Portion_1(hashMap);
        this.getAddressForm();
      }
      return this;
   }
   void getAddressForm()
   {
        this.userName = this.request.getParameter((UserData_jclinit(), UserData_USERNAME));
        if (this.userName == null) {
            this.userName = this.request.getParameter((WeblisketSessionData_jclinit(), WeblisketSessionData_REMOVABLEUSERNAME));
        }
        this.streetAddress = (StreetAddress { }).jinit_StreetAddress_1_HttpServletRequest(this.request);
   }
   virtual JString drop()
   {
      ShippingAddressesEntity jtemp1;
      LogConfigTypeFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString success;
            jtemp1 = (ShippingAddressesEntity { }).jinit_ShippingAddressesEntity_1(this.stringUtil.EMPTY_STRING);
            success = jtemp1.drop();
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.SQLTAGS)) {
                this.logUtil.putF(success, this, this.commonStrings.DROP);
            }
            { JString jreturnValue = success; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to drop Admin table");
            jtemp3 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp3.SQLTAGSERROR)) {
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
      ShippingAddressesEntity jtemp4;
      LogConfigTypeFactory jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JString success;
            jtemp4 = (ShippingAddressesEntity { }).jinit_ShippingAddressesEntity_1(this.stringUtil.EMPTY_STRING);
            success = jtemp4.createTable();
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("create()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to create user table");
            jtemp6 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.SQLTAGSERROR)) {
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
      AbSqlTableUtil jtemp7;
      StringUtil jtemp8;
      LogConfigTypeFactory jtemp9;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JString success;
            JString result;
            success = JR_lit("Restore Successful");
            jtemp8 = StringUtil_getInstance();
            jtemp7 = AbSqlTableUtil_getInstance();
            result = jtemp7.restoreTable((ShippingAddressesEntity { }).jinit_ShippingAddressesEntity_1(jtemp8.EMPTY_STRING), this.portion);
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLTAGS)) {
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
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.SQLTAGSERROR)) {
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
      AbSqlTableUtil jtemp11;
      StringUtil jtemp12;
      LogConfigTypeFactory jtemp13;
      LogConfigTypeFactory jtemp14;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JString success;
            JString result;
            success = JR_lit("Backup Successful");
            jtemp12 = StringUtil_getInstance();
            jtemp11 = AbSqlTableUtil_getInstance();
            result = jtemp11.backupTable((ShippingAddressesEntity { }).jinit_ShippingAddressesEntity_1(jtemp12.EMPTY_STRING));
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.SQLTAGS)) {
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
            jtemp14 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("backup()"), e);
            }
            return error;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
   virtual JString insert()
   {
      ShippingAddressesEntityFactory jtemp15;
      ShippingAddressesEntityFactory jtemp16;
      LogConfigTypeFactory jtemp17;
      LogConfigTypeFactory jtemp18;
        {
            JR_Frame jtry5;
            Throwable jrethrow5 = null;
            JR_push(&jtry5);
            if (setjmp(jtry5.buf) == 0) {
            JString success;
            success = JR_lit("Successfully Added Shipping Address");
            jtemp16 = ShippingAddressesEntityFactory_getInstance();
            jtemp15 = jtemp16.getInstance1(this.weblisketSession.getUserName());
            jtemp15.add(this.streetAddress);
            jtemp17 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp17.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("insert"));
            }
            { JString jreturnValue = success; JR_pop(&jtry5); return jreturnValue; }
            JR_pop(&jtry5);
            } else {
            Throwable jcaught5 = jtry5.exception;
            if (JR_isA(jcaught5, class(Exception))) {
            Exception e = (Exception)jcaught5;
            JString error;
            error = JR_lit("Failed to add Shipping streetAddress");
            jtemp18 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp18.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("insert"), e);
            }
            return error;
            }
            else jrethrow5 = jcaught5;
            }
            if (jrethrow5 != null) JR_throw(jrethrow5);
        }
   }
   virtual JString update()
   {
      ShippingAddressesEntityFactory jtemp19;
      ShippingAddressesEntityFactory jtemp20;
      LogConfigTypeFactory jtemp21;
      LogConfigTypeFactory jtemp22;
        {
            JR_Frame jtry6;
            Throwable jrethrow6 = null;
            JR_push(&jtry6);
            if (setjmp(jtry6.buf) == 0) {
            JString success;
            success = JR_lit("Successfully Updated Shipping Address");
            jtemp20 = ShippingAddressesEntityFactory_getInstance();
            jtemp19 = jtemp20.getInstance1(this.weblisketSession.getUserName());
            jtemp19.update(this.streetAddress);
            jtemp21 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp21.SQLTAGS)) {
                this.logUtil.putF(JR_lit("Successfull update of a Users Shipping Address table"), this, JR_lit("update()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry6); return jreturnValue; }
            JR_pop(&jtry6);
            } else {
            Throwable jcaught6 = jtry6.exception;
            if (JR_isA(jcaught6, class(Exception))) {
            Exception e = (Exception)jcaught6;
            JString error;
            error = JR_lit("Failed update of a Users Shipping Address Table");
            jtemp22 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp22.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("update"), e);
            }
            return error;
            }
            else jrethrow6 = jcaught6;
            }
            if (jrethrow6 != null) JR_throw(jrethrow6);
        }
   }
   JString setToBillingAddress()
   {
      BillingAddressesEntityFactory jtemp23;
      BillingAddressesEntityFactory jtemp24;
      ShippingAddressesEntityFactory jtemp25;
      ShippingAddressesEntityFactory jtemp26;
      StringUtil jtemp27;
      LogConfigTypeFactory jtemp28;
        {
            JR_Frame jtry7;
            Throwable jrethrow7 = null;
            JR_push(&jtry7);
            if (setjmp(jtry7.buf) == 0) {
            StreetAddress streetAddress;
            jtemp24 = BillingAddressesEntityFactory_getInstance();
            jtemp23 = jtemp24.getInstance1(this.weblisketSession.getUserName());
            streetAddress = jtemp23.getDefault();
            if (streetAddress != null) {
                jtemp26 = ShippingAddressesEntityFactory_getInstance();
                jtemp25 = jtemp26.getInstance1(this.weblisketSession.getUserName());
                jtemp25.add(streetAddress);
            } else {
                { JString jreturnValue = JR_lit("No Billing Address"); JR_pop(&jtry7); return jreturnValue; }
            }
            jtemp27 = StringUtil_getInstance();
            { JString jreturnValue = jtemp27.EMPTY_STRING; JR_pop(&jtry7); return jreturnValue; }
            JR_pop(&jtry7);
            } else {
            Throwable jcaught7 = jtry7.exception;
            if (JR_isA(jcaught7, class(Exception))) {
            Exception e = (Exception)jcaught7;
            JString error;
            error = JR_lit("Failed Setting Shipping address to Billing Address");
            jtemp28 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp28.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("setToBillingAddress()"), e);
            }
            return error;
            }
            else jrethrow7 = jcaught7;
            }
            if (jrethrow7 != null) JR_throw(jrethrow7);
        }
   }
   virtual JString delete_()
   {
      ShippingAddressesEntityFactory jtemp29;
      ShippingAddressesEntityFactory jtemp30;
      LogConfigTypeFactory jtemp31;
      LogConfigTypeFactory jtemp32;
        {
            JR_Frame jtry8;
            Throwable jrethrow8 = null;
            JR_push(&jtry8);
            if (setjmp(jtry8.buf) == 0) {
            JString success;
            success = JR_lit("Successfully Removed Shipping Address");
            jtemp30 = ShippingAddressesEntityFactory_getInstance();
            jtemp29 = jtemp30.getInstance1(this.weblisketSession.getUserName());
            jtemp29.remove((Integer { }).jinit_Integer_1_String(this.streetAddress.getId()));
            jtemp31 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp31.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("remove()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry8); return jreturnValue; }
            JR_pop(&jtry8);
            } else {
            Throwable jcaught8 = jtry8.exception;
            if (JR_isA(jcaught8, class(Exception))) {
            Exception e = (Exception)jcaught8;
            JString error;
            error = JR_lit("Failed to remove Shipping Address");
            jtemp32 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp32.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("remove()"), e);
            }
            return error;
            }
            else jrethrow8 = jcaught8;
            }
            if (jrethrow8 != null) JR_throw(jrethrow8);
        }
   }
   virtual JString set_()
   {
      ShippingAddressesEntityFactory jtemp33;
      ShippingAddressesEntityFactory jtemp34;
      LogConfigTypeFactory jtemp35;
      LogConfigTypeFactory jtemp36;
        {
            JR_Frame jtry9;
            Throwable jrethrow9 = null;
            JR_push(&jtry9);
            if (setjmp(jtry9.buf) == 0) {
            JString success;
            success = JR_lit("Successfully Set Shipping Address");
            jtemp34 = ShippingAddressesEntityFactory_getInstance();
            jtemp33 = jtemp34.getInstance1(this.weblisketSession.getUserName());
            jtemp33.setDefault(this.streetAddress.getId());
            jtemp35 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp35.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("set()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry9); return jreturnValue; }
            JR_pop(&jtry9);
            } else {
            Throwable jcaught9 = jtry9.exception;
            if (JR_isA(jcaught9, class(Exception))) {
            Exception e = (Exception)jcaught9;
            JString error;
            error = JR_lit("Failed to set Shipping Address");
            jtemp36 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp36.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("set()"), e);
            }
            return error;
            }
            else jrethrow9 = jcaught9;
            }
            if (jrethrow9 != null) JR_throw(jrethrow9);
        }
   }
};


void ShippingAddressHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


