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
// package bundle.input.automation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BundleActivator"
import "InputAutomationBundleActivatorListenerInterface"
import "LogUtil"
import "CommonStrings"
import "BundleContext"
import "InputAutomationNewBundleRunnable"
import "InputAutomationJFrame"
import "OSGIActivatorUtil"
import "InputAutomationServiceFactory"
import "InputAutomationConfigurationModuleChangeListener"
import "InputAutomationRobotChangeListener"
import "InputAutomationRobotServiceConsumer"
import "InputAutomationModuleServiceConsumer"

public class InputAutomationBundleActivator : JObject
{
public:
   LogUtil logUtil;
   CommonStrings commonStrings;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "BundleActivator") || !strcmp(jname, "InputAutomationBundleActivatorListenerInterface") || JObject::jimplements(jname);
   }

   void jfields_InputAutomationBundleActivator()
   {
    this.logUtil = LogUtil_getInstance();
    this.commonStrings = CommonStrings_getInstance();
   }

   InputAutomationBundleActivator jinit_InputAutomationBundleActivator_0()
   {
      jinit_JObject_0();
      jfields_InputAutomationBundleActivator();
      return this;
   }
   virtual void start(JObject bundleContext)
   {
        {
            JR_Frame jtry1;
            Throwable jrethrow1 = null;
            JR_push(&jtry1);
            if (setjmp(jtry1.buf) == 0) {
            this.logUtil.putF(this.commonStrings.START, this, this.commonStrings.START);
            InputAutomationBundleActivator_bundleContext = bundleContext;
            InputAutomationBundleActivator_moduleManagementThread = (Thread { }).jinit_Thread_1_Runnable((InputAutomationNewBundleRunnable { }).jinit_InputAutomationNewBundleRunnable_1(this));
            InputAutomationBundleActivator_moduleManagementThread.start();
            InputAutomationJFrame_create(this);
            JR_pop(&jtry1);
            } else {
            Throwable jcaught1 = jtry1.exception;
            if (JR_isA(jcaught1, class(Exception))) {
            Exception e = (Exception)jcaught1;
            this.logUtil.put(this.commonStrings.EXCEPTION, this, this.commonStrings.START, e);
            JR_throw(e);
            }
            else jrethrow1 = jcaught1;
            }
            if (jrethrow1 != null) JR_throw(jrethrow1);
        }
   }
   virtual void registerAsService()
   {
        OSGIActivatorUtil_registerAsService_3(InputAutomationBundleActivator_getBundleContext(), InputAutomationServiceFactory_getInstance(), JR_classOf(class(JObject)).getName());
        OSGIActivatorUtil_registerAsService_3(InputAutomationBundleActivator_getBundleContext(), InputAutomationServiceFactory_getInstance(), JR_classOf(class(JObject)).getName());
   }
   virtual void useServices()
   {
      InputAutomationRobotServiceConsumer jtemp1;
      InputAutomationModuleServiceConsumer jtemp2;
        jtemp1 = (InputAutomationRobotServiceConsumer { }).jinit_InputAutomationRobotServiceConsumer_1(InputAutomationBundleActivator_getBundleContext());
        jtemp1.process();
        jtemp2 = (InputAutomationModuleServiceConsumer { }).jinit_InputAutomationModuleServiceConsumer_1(InputAutomationBundleActivator_getBundleContext());
        jtemp2.process();
   }
   virtual void stop(JObject context)
   {
        this.logUtil.putF(this.commonStrings.START, this, JR_lit("stop"));
        if (InputAutomationJFrame_getInstance() != null) {
            InputAutomationJFrame_destroy();
        } else {
            this.logUtil.putF(JR_lit("Nothing to stop"), this, JR_lit("stop"));
        }
   }
};

Thread InputAutomationBundleActivator_moduleManagementThread = null;
JObject InputAutomationBundleActivator_bundleContext = null;

void InputAutomationBundleActivator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject InputAutomationBundleActivator_getBundleContext()
{
        return InputAutomationBundleActivator_bundleContext;
}


