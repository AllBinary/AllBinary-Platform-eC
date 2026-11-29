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
// package org.allbinary.input.automation.module.osgi
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BundleActivator"
import "LogUtil"
import "CommonStrings"
import "InputAutomationModuleFactoryInterface"
import "ServiceFactory"
import "InputAutomationConfigurationModuleChangeListener"
import "ServiceReference"
import "BundleContext"
import "InputAutomationConfigurationUtil"
import "InputAutomationConfigurationModuleChangeEvent"
import "OSGIActivatorUtil"
import "InputAutomationModuleServiceInterface"

public class InputAutomationModuleBundleActivator : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;
   InputAutomationModuleFactoryInterface * inputAutomationModuleInterface;
   JObject serviceFactory;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BundleActivator") || JObject::jimplements(jname);
   }

   void jfields_InputAutomationModuleBundleActivator()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }
   InputAutomationModuleBundleActivator jinit_InputAutomationModuleBundleActivator_0()
   {
      jinit_JObject_0();
      jfields_InputAutomationModuleBundleActivator();
      {
        this.init();
      }
      return this;
   }
   virtual void init()
   {
        JR_throw((RuntimeException { }).jinit_RuntimeException_0());
   }
   JObject getInputAutomationConfigurationModuleChangeListener(JObject context)
   {
        JObject serviceReference;
        serviceReference = ((JObject)((void * (*)(void *, void *))JR_method(context, "getServiceReference"))(context, JR_classOf(class(JObject)).getName()));
        if (serviceReference != null) {
            JObject inputAutomationConfigurationModuleChangeListener;
            inputAutomationConfigurationModuleChangeListener = ((JObject)(((JObject)((void * (*)(void *, void *))JR_method(context, "getService"))(context, serviceReference))));
            if (inputAutomationConfigurationModuleChangeListener == null) {
                JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Service For ServiceReference")));
            }
            return inputAutomationConfigurationModuleChangeListener;
        } else {
            this.logUtil.putF(JR_concat(JR_ofString(JR_lit("No ServiceReference: ")), JR_ofString(JR_classOf(class(JObject)).getName())), this, JR_lit("addModules"));
            return null;
        }
   }
   void addModules(JObject context)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            JObject inputAutomationConfigurationModuleChangeListener;
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("addModules"));
            inputAutomationConfigurationModuleChangeListener = this.getInputAutomationConfigurationModuleChangeListener(context);
            if (inputAutomationConfigurationModuleChangeListener != null) {
                
                { int index; for (index = 0; index < JR_len(this.getInputAutomationModuleInterface()); index++) {
                    InputAutomationConfigurationModuleChangeEvent inputAutomationConfigurationModuleChangeEvent;
                    inputAutomationConfigurationModuleChangeEvent = InputAutomationConfigurationUtil_getChangeEvent(this.getInputAutomationModuleInterface()[index]);
                    ((void (*)(void *, void *))JR_method(inputAutomationConfigurationModuleChangeListener, "onAdd"))(inputAutomationConfigurationModuleChangeListener, inputAutomationConfigurationModuleChangeEvent);
                } }
            }
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, JR_lit("addModules"));
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void registerAsService(JObject bundleContext)
   {
        OSGIActivatorUtil_registerAsService_3(bundleContext, this.getServiceFactory(), JR_classOf(class(JObject)).getName());
   }
   void removeModules(JObject context)
   {
        {
            JR_Frame jtry2;
            Throwable jrethrow2 = null;
            JR_push(&jtry2);
            if (setjmp(jtry2.buf) == 0) {
            JObject inputAutomationConfigurationModuleChangeListener;
            this.logUtil.putF(this.commonStrings.START, this, JR_lit("removeModules"));
            inputAutomationConfigurationModuleChangeListener = this.getInputAutomationConfigurationModuleChangeListener(context);
            if (inputAutomationConfigurationModuleChangeListener != null) {
                
                { int index; for (index = 0; index < JR_len(this.getInputAutomationModuleInterface()); index++) {
                    InputAutomationConfigurationModuleChangeEvent inputAutomationConfigurationModuleChangeEvent;
                    inputAutomationConfigurationModuleChangeEvent = InputAutomationConfigurationUtil_getChangeEvent(this.getInputAutomationModuleInterface()[index]);
                    ((void (*)(void *, void *))JR_method(inputAutomationConfigurationModuleChangeListener, "onRemove"))(inputAutomationConfigurationModuleChangeListener, inputAutomationConfigurationModuleChangeEvent);
                } }
            }
            JR_pop(&jtry2);
            } else {
            Throwable jcaught2 = jtry2.exception;
            if (JR_isA(jcaught2, class(Exception))) {
            Exception e = (Exception)jcaught2;
            this.logUtil.putF(this.commonStrings.EXCEPTION, this, JR_lit("removeModules"));
            }
            else jrethrow2 = jcaught2;
            }
            if (jrethrow2 != null) JR_throw(jrethrow2);
        }
   }
   virtual void start(JObject context)
   {
        this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.START);
        this.addModules(context);
        this.registerAsService(context);
   }
   virtual void stop(JObject context)
   {
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("stop"));
        this.removeModules(context);
   }
   virtual InputAutomationModuleFactoryInterface * getInputAutomationModuleInterface()
   {
        return this.inputAutomationModuleInterface;
   }
   virtual void setInputAutomationModuleInterface(InputAutomationModuleFactoryInterface * inputAutomationModuleInterface)
   {
        this.inputAutomationModuleInterface = inputAutomationModuleInterface;
   }
   virtual JObject getServiceFactory()
   {
        return this.serviceFactory;
   }
   virtual void setServiceFactory(JObject serviceObject)
   {
        this.serviceFactory = serviceObject;
   }
};


void InputAutomationModuleBundleActivator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


