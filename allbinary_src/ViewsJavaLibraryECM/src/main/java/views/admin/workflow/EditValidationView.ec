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
// package views.admin.workflow
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "WorkFlowView"
import "ValidationComponentInterface"
import "LogUtil"
import "TransformInfoHttpInterface"
import "WorkFlowData"
import "TransformInfoInterface"
import "WorkFlowEntityFactory"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "Document"
import "Node"

public class EditValidationView : WorkFlowView
{
public:
   LogUtil logUtil;
   JString workFlowName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || WorkFlowView::jimplements(jname);
   }

   void jfields_EditValidationView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   EditValidationView jinit_EditValidationView_1(JObject transformInfoInterface)
   {
      PageContext jtemp2;
      WorkFlowData jtemp3;
      {
        JObject httpTransformInfoInterface;
        jinit_WorkFlowView_1(transformInfoInterface);
        jfields_EditValidationView();
        httpTransformInfoInterface = ((JObject)(this.getTransformInfoInterface()));
        jtemp3 = WorkFlowData_getInstance();
        jtemp2 = ((PageContext)((void * (*)(void *))JR_method(httpTransformInfoInterface, "getPageContext"))(httpTransformInfoInterface));
        
        this.workFlowName = jtemp2.getRequest().getParameter(jtemp3.NAME);
      }
      return this;
   }
   virtual Boolean isValid()
   {
      WorkFlowEntity jtemp4;
      WorkFlowEntityFactory jtemp5;
      JObject jtemp6;
      LogConfigTypeFactory jtemp7;
      LogConfigTypeFactory jtemp8;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.workFlowName == null) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp6 = this.getTransformInfoInterface();
            jtemp5 = WorkFlowEntityFactory_getInstance();
            jtemp4 = jtemp5.create2();
            if (jtemp4.get__2(this.workFlowName, ((JString)((void * (*)(void *))JR_method(jtemp6, "getStoreName"))(jtemp6))) == null) {
                jtemp7 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.VIEW)) {
                    this.logUtil.putF(JR_lit("WorkFlow does not exist."), this, this.commonStrings.IS_VALID);
                }
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            { Boolean jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.VIEWERROR)) {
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
      WorkFlowEntity jtemp9;
      WorkFlowEntityFactory jtemp10;
      JObject jtemp11;
      LogConfigTypeFactory jtemp12;
      LogConfigTypeFactory jtemp13;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            if (this.workFlowName == null) {
                stringBuffer.append(JR_lit("WorkFlow name is invalid<br />"));
            }
            jtemp11 = this.getTransformInfoInterface();
            jtemp10 = WorkFlowEntityFactory_getInstance();
            jtemp9 = jtemp10.create2();
            if (jtemp9.get__2(this.workFlowName, ((JString)((void * (*)(void *))JR_method(jtemp11, "getStoreName"))(jtemp11))) == null) {
                jtemp12 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp12.VIEW)) {
                    this.logUtil.putF(JR_lit("WorkFlow does not exist."), this, JR_lit("validationInfo()"));
                }
                stringBuffer.append(JR_lit("WorkFlow does not exist<br />"));
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp13 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.VIEWERROR)) {
                this.logUtil.put(JR_lit("Failed to generate validation error info"), this, JR_lit("validationInfo()"), e);
            }
            return JR_lit("Error Validating Form");
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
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
   virtual JObject getTransformInfoInterface()
   {
        return WorkFlowView::getTransformInfoInterface();
   }
};


void EditValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


