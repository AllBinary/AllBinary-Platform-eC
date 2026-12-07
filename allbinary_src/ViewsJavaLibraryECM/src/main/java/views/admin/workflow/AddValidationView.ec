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
import "ServiceClientInformationInterfaceFactory"
import "AbeClientInformationInterface"
import "NewWorkFlowFactory"
import "TransformInfoInterface"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "StringMaker"
import "WorkFlowEntityFactory"
import "Document"
import "Node"

public class AddValidationView : WorkFlowView
{
public:
   LogUtil logUtil;
   JObject abeClientInformation;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "ValidationComponentInterface") || !strcmp(jname, "TransformInterface") || !strcmp(jname, "ValidationInterface") || !strcmp(jname, "DomDocumentMappingInterface") || !strcmp(jname, "CompositeTransformInfoInterface") || WorkFlowView::jimplements(jname);
   }

   void jfields_AddValidationView()
   {
    this.logUtil = LogUtil_getInstance();
    this.abeClientInformation = ServiceClientInformationInterfaceFactory_getInstance();
   }
   AddValidationView jinit_AddValidationView_1(JObject transformInfoInterface)
   {
      NewWorkFlowFactory jtemp1;
      {
        jinit_WorkFlowView_1(transformInfoInterface);
        jfields_AddValidationView();
        jtemp1 = NewWorkFlowFactory_getInstance();
        this.workFlowInterface = jtemp1.getInstance3(this.abeClientInformation, this.getPropertiesHashMap(), this.getPageContext());
      }
      return this;
   }
   virtual Boolean isValid()
   {
      LogConfigTypeFactory jtemp2;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            { Boolean jreturnValue = true; JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEWERROR)) {
                this.logUtil.put(JR_lit("Failed to validate"), this, this.commonStrings.IS_VALID, e);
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
      WorkFlowEntity jtemp3;
      WorkFlowEntityFactory jtemp4;
      JObject jtemp5;
      LogConfigTypeFactory jtemp6;
      LogConfigTypeFactory jtemp7;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            StringMaker stringBuffer;
            stringBuffer = (StringMaker { }).jinit_StringMaker_0();
            jtemp5 = this.getTransformInfoInterface();
            jtemp4 = WorkFlowEntityFactory_getInstance();
            jtemp3 = jtemp4.create2();
            if (jtemp3.get__2(((JString)((void * (*)(void *))JR_method(this.workFlowInterface, "getName"))(this.workFlowInterface)), ((JString)((void * (*)(void *))JR_method(jtemp5, "getStoreName"))(jtemp5))) != null) {
                jtemp6 = LogConfigTypeFactory_getInstance();
                if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp6.VIEW)) {
                    this.logUtil.putF(JR_lit("Workflow already exist"), this, JR_lit("validationInfo()"));
                }
                stringBuffer.append(JR_lit("The WorkFlow name you selected is already in use.<br/>  Please select another Name.<br />"));
            }
            { JString jreturnValue = stringBuffer.toString(); JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp7 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp7.VIEWERROR)) {
                this.logUtil.put(JR_lit("Failed to generate validation error info"), this, JR_lit("validationInfo()"), e);
            }
            return JR_lit("Error Getting Validation Info");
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


void AddValidationView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


