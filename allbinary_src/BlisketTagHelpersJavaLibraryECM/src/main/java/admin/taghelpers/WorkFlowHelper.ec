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
import "HashMap"
import "PageContext"
import "Portion"
import "WorkFlowEntityFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "AbSqlTableUtil"

public class WorkFlowHelper : BasicTable
{
public:
   LogUtil logUtil;
   HashMap hashMap;
   PageContext pageContext;
   Portion portion;

   void jfields_WorkFlowHelper()
   {
    this.logUtil = LogUtil_getInstance();
   }
   WorkFlowHelper jinit_WorkFlowHelper_2(HashMap hashMap, PageContext pageContext)
   {
      jinit_BasicTable_0();
      jfields_WorkFlowHelper();
      {
        this.hashMap = hashMap;
        this.pageContext = pageContext;
        this.portion = (Portion { }).jinit_Portion_1(hashMap);
      }
      return this;
   }
   virtual JString drop()
   {
      WorkFlowEntity jtemp1;
      WorkFlowEntityFactory jtemp2;
      LogConfigTypeFactory jtemp3;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            jtemp2 = WorkFlowEntityFactory_getInstance();
            jtemp1 = jtemp2.create2();
            { JString jreturnValue = jtemp1.dropTable(); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            JString error;
            error = JR_lit("Failed to drop view info table");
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
      WorkFlowEntity jtemp4;
      WorkFlowEntityFactory jtemp5;
      LogConfigTypeFactory jtemp6;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            jtemp5 = WorkFlowEntityFactory_getInstance();
            jtemp4 = jtemp5.create2();
            { JString jreturnValue = jtemp4.createTable(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            JString error;
            error = JR_lit("Failed to create workflow table");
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
      WorkFlowEntityFactory jtemp8;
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
            jtemp8 = WorkFlowEntityFactory_getInstance();
            jtemp7 = AbSqlTableUtil_getInstance();
            result = jtemp7.restoreTable(jtemp8.create2(), this.portion);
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
      WorkFlowEntityFactory jtemp12;
      LogConfigTypeFactory jtemp13;
      LogConfigTypeFactory jtemp14;
        {
            JR_Frame jtry4;
            Throwable jrethrow4 = null;
            JR_push(&jtry4);
            if (setjmp(jtry4.buf) == 0) {
            JString success;
            JString result;
            success = JR_lit("Restore Successful");
            jtemp12 = WorkFlowEntityFactory_getInstance();
            jtemp11 = AbSqlTableUtil_getInstance();
            result = jtemp11.backupTable(jtemp12.create2());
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
};


void WorkFlowHelper_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


