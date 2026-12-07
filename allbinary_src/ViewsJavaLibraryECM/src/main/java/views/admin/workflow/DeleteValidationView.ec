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
import "WorkFlowData"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformInfoInterface"
import "WorkFlowEntityFactory"
import "StringMaker"
import "Document"
import "Node"

public class DeleteValidationView : WorkFlowView
{
public:
   LogUtil logUtil;
   JString workFlowName;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || WorkFlowView::jimplements(jname);
   }

   void jfields_DeleteValidationView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   DeleteValidationView jinit_DeleteValidationView_1(JObject transformInfoInterface)
   {
      PageContext jtemp2;
      WorkFlowData jtemp3;
      LogConfigTypeFactory jtemp4;
      {
        jinit_WorkFlowView_1(transformInfoInterface);
        jfields_DeleteValidationView();
        jtemp3 = WorkFlowData_getInstance();
        jtemp2 = this.getPageContext();
        
        this.workFlowName = jtemp2.getRequest().getParameter(jtemp3.NAME);
        jtemp4 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp4.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Name: ")), JR_ofString(this.workFlowName)), this, this.commonStrings.CONSTRUCTOR);
        }
      }
      return this;
   }
   virtual Boolean isValid()
   {
      WorkFlowEntity jtemp5;
      WorkFlowEntityFactory jtemp6;
      WeblisketSession jtemp7;
      LogConfigTypeFactory jtemp8;
      LogConfigTypeFactory jtemp9;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            if (this.workFlowName == null) {
                { Boolean jreturnValue = false; JR_pop(&jtry1); return jreturnValue; }
            }
            jtemp7 = this.getWeblisketSession();
            jtemp6 = WorkFlowEntityFactory_getInstance();
            jtemp5 = jtemp6.create2();
            if (jtemp5.get__2(this.workFlowName, jtemp7.getStoreName()) == null) {
                jtemp8 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.VIEW)) {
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
            jtemp9 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp9.VIEWERROR)) {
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
      WorkFlowEntity jtemp10;
      WorkFlowEntityFactory jtemp11;
      WeblisketSession jtemp12;
      LogConfigTypeFactory jtemp13;
      LogConfigTypeFactory jtemp14;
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
            jtemp12 = this.getWeblisketSession();
            jtemp11 = WorkFlowEntityFactory_getInstance();
            jtemp10 = jtemp11.create2();
            if (jtemp10.get__2(this.workFlowName, jtemp12.getStoreName()) == null) {
                jtemp13 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp13.VIEW)) {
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
            jtemp14 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp14.VIEWERROR)) {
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


void DeleteValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


