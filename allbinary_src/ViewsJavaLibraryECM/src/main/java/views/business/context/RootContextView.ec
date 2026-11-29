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
// package views.business.context
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "HttpStoreComponentView"
import "TransformTemplateInterface"
import "LogUtil"
import "LogConfigTypes"
import "LogConfigTypeFactory"
import "TransformInfoInterface"
import "TransformFactory"
import "TransformInterface"
import "NoTemplateTransformInfoObjectConfig"
import "BasicArrayList"
import "TransformInfo"
import "StringValidationUtil"

public class RootContextView : HttpStoreComponentView
{
public:
   LogUtil logUtil;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "TransformTemplateInterface") || HttpStoreComponentView::jimplements(jname);
   }

   void jfields_RootContextView()
   {
    this.logUtil = LogUtil_getInstance();
   }
   RootContextView jinit_RootContextView_1(JObject transformInfoInterface)
   {
      LogConfigTypeFactory jtemp1;
      {
        jinit_HttpStoreComponentView_1(transformInfoInterface);
        jfields_RootContextView();
        jtemp1 = LogConfigTypeFactory_getInstance();
        if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp1.VIEW)) {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(transformInfoInterface, "getName"))(transformInfoInterface)))), this, JR_lit("RootContextView()"));
        }
      }
      return this;
   }
   virtual JString view()
   {
      LogConfigTypeFactory jtemp2;
      TransformFactory jtemp4;
      LogConfigTypeFactory jtemp5;
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JString viewName;
            JObject componentInterface;
            jtemp2 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp2.VIEW)) {
                
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("View Name: ")), JR_ofString(((JString)((void * (*)(void *))JR_method(this.getTransformInfoInterface(), "getName"))(this.getTransformInfoInterface())))), this, JR_lit("view()"));
            }
            viewName = this.getName();
            jtemp4 = TransformFactory_getInstance();
            componentInterface = jtemp4.getInstance3(this.abeClientInformation, viewName, this.getTransformInfoInterface());
            { JString jreturnValue = ((JString)((void * (*)(void *))JR_method(componentInterface, "view"))(componentInterface)); JR_pop(&jtry1); return jreturnValue; }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            jtemp5 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp5.TAGHELPERERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("view()"), e);
            }
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual JString getName()
   {
      LogConfigTypeFactory jtemp8;
      StringValidationUtil jtemp9;
      LogConfigTypeFactory jtemp10;
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            NoTemplateTransformInfoObjectConfig objectConfig;
            BasicArrayList componentsVector;
            TransformInfo transformInfoInterface;
            JString viewName;
            
            
            objectConfig = (NoTemplateTransformInfoObjectConfig { }).jinit_NoTemplateTransformInfoObjectConfig_2(this.getTransformInfoInterface(), ((Document)((void * (*)(void *))JR_method(((JObject)((void * (*)(void *))JR_method(this.getTransformInfoInterface(), "getObjectConfigInterface"))(this.getTransformInfoInterface())), "toXmlDoc"))(((JObject)((void * (*)(void *))JR_method(this.getTransformInfoInterface(), "getObjectConfigInterface"))(this.getTransformInfoInterface())))));
            componentsVector = objectConfig.getTransforms();
            if (componentsVector.size() == 0) {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("Template View Not Set - No Components")));
            }
            if (componentsVector.size() > 1) {
                JR_throw((Exception { }).jinit_Exception_1(JR_concat(JR_ofString(JR_lit("To Many Root Template Views: ")), JR_ofInt(componentsVector.size()))));
            }
            transformInfoInterface = ((TransformInfo)(componentsVector.get_(0)));
            viewName = transformInfoInterface.getName();
            jtemp8 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp8.VIEW)) {
                this.logUtil.putF(JR_concat(JR_ofString(JR_lit("Root Template With View Name: ")), JR_ofString(viewName)), this, JR_lit("getName()"));
            }
            jtemp9 = StringValidationUtil_getInstance();
            if (jtemp9.isEmpty(viewName)) {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("Template View Not Set - No View Name")));
            }
            { JString jreturnValue = viewName; JR_pop(&jtry2); return jreturnValue; }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            jtemp10 = LogConfigTypeFactory_getInstance();
            if ((LogConfigTypes_jclinit(), LogConfigTypes_LOGGING).contains(jtemp10.VIEWERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, JR_lit("getName()"), e);
            }
            JR_throw(e);
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
};


void RootContextView_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


