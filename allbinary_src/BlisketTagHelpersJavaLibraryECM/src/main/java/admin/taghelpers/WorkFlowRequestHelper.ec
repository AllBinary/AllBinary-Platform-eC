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
import "ServiceClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "WorkFlowInterface"
import "NewWorkFlowFactory"
import "HashMap"
import "PageContext"
import "StringUtil"
import "WorkFlowEntityFactory"
import "WorkFlowData"
import "LogConfigTypes"
import "LogConfigTypeFactory"

public class WorkFlowRequestHelper : ModifyTable
{
public:
   LogUtil logUtil;
   JObject abeClientInformation;
   JObject workFlowInterface;

   void jfields_WorkFlowRequestHelper()
   {
    this.logUtil = LogUtil_getInstance();
    this.abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
   }
   WorkFlowRequestHelper jinit_WorkFlowRequestHelper_2(HashMap hashMap, PageContext pageContext)
   {
      NewWorkFlowFactory jtemp1;
      jinit_ModifyTable_0();
      jfields_WorkFlowRequestHelper();
      {
        jtemp1 = NewWorkFlowFactory_getInstance();
        this.workFlowInterface = jtemp1.getInstance3(this.abeClientInformation, hashMap, pageContext);
      }
      return this;
   }
   virtual JString delete_()
   {
      WorkFlowEntity jtemp2;
      WorkFlowEntityFactory jtemp3;
      WorkFlowData jtemp4;
      LogConfigTypeFactory jtemp5;
      WorkFlowData jtemp6;
      LogConfigTypeFactory jtemp7;
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            StringUtil stringUtil;
            JString success;
            stringUtil = StringUtil_getInstance();
            jtemp3 = WorkFlowEntityFactory_getInstance();
            jtemp2 = jtemp3.create2();
            jtemp2.delete_(((JString)((void * (*)(void *))JR_method(this.workFlowInterface, "getName"))(this.workFlowInterface)), stringUtil.EMPTY_STRING);
            jtemp4 = WorkFlowData_getInstance();
            success = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Successfully Removed the workflow with ")), JR_ofString(jtemp4.NAME))), JR_ofString(JR_lit("= ")))), JR_ofString(((JString)((void * (*)(void *))JR_method(this.workFlowInterface, "getName"))(this.workFlowInterface))))), JR_ofString(JR_lit(" from ")));
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("delete()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            {
                JR_Frame jtry2;
                Throwable jrethrow2 = null;
                JR_push(&jtry2);
                if (setjmp(jtry2.buf) == 0) {
                JString error;
                jtemp6 = WorkFlowData_getInstance();
                error = JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_concat(JR_ofString(JR_lit("Failed to remove workflow with ")), JR_ofString(jtemp6.NAME))), JR_ofString(JR_lit("= ")))), JR_ofString(((JString)((void * (*)(void *))JR_method(this.workFlowInterface, "getName"))(this.workFlowInterface))))), JR_ofString(JR_lit(" from ")));
                jtemp7 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.SQLTAGSERROR)) {
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("delete()"), e);
                }
                JR_throw((Exception { }).jinit_Exception_1_Throwable(e));
                JR_pop(&jtry2);
                } else {
                Throwable jcaught2 = jtry2.exception;
                if (JR_isA(jcaught2, class(Exception))) {
                Exception e2 = (Exception)jcaught2;
                JString error;
                error = JR_lit("Failed to get data from workflowinterface to set error string");
                jtemp8 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.SQLTAGSERROR)) {
                    this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("delete()"), e2);
                }
                return error;
                }
                else jrethrow2 = jcaught2;
                }
                if (jrethrow2 != null) JR_throw(jrethrow2);
            }
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString insert()
   {
      LogConfigTypeFactory jtemp9;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry3;
            Throwable jrethrow3 = null;
            JR_push(&jtry3);
            if (setjmp(jtry3.buf) == 0) {
            JString success;
            success = JR_lit("New User Successfully added to the Users Table");
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("add()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry3); return jreturnValue; }
            JR_pop(&jtry3);
            } else {
            Throwable jcaught3 = jtry3.exception;
            if (JR_isA(jcaught3, class(Exception))) {
            Exception e = (Exception)jcaught3;
            JString error;
            error = JR_lit("Failed to add User");
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("add()"), e);
            }
            return error;
            }
            else jrethrow3 = jcaught3;
            }
            if (jrethrow3 != null) JR_throw(jrethrow3);
        }
   }
   virtual JString update()
   {
      LogConfigTypeFactory jtemp11;
      LogConfigTypeFactory jtemp12;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JString success;
            success = JR_lit("Updated WorkFlow Successfully");
            jtemp11 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp11.SQLTAGS)) {
                this.logUtil.putF(success, this, JR_lit("update()"));
            }
            { JString jreturnValue = success; JR_pop(&jtry4); return jreturnValue; }
            JR_pop(&jtry4);
            } else {
            Throwable jcaught4 = jtry4.exception;
            if (JR_isA(jcaught4, class(Exception))) {
            Exception e = (Exception)jcaught4;
            JString error;
            error = JR_lit("Failed to update WorkFlow");
            jtemp12 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.SQLTAGSERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("update()"), e);
            }
            return error;
            }
            else jrethrow4 = jcaught4;
            }
            if (jrethrow4 != null) JR_throw(jrethrow4);
        }
   }
};


void WorkFlowRequestHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


