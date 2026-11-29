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
// package org.allbinary.input.automation.osgi
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Bundle"
import "InputAutomationBundleActivator"
import "BundleContext"
import "BasicTextJDialog"
import "JDialog"

public class DesktopBundle : JObject
{
public:
   JObject bundle;
   DesktopBundle jinit_DesktopBundle_0()
   {
      jinit_JObject_0();
      {
        JObject bundleContext;
        bundleContext = InputAutomationBundleActivator_getBundleContext();
        if (bundleContext != null) {
            JObject * bundleArray;
            bundleArray = ((JObject *)((void * (*)(void *))JR_method(bundleContext, "getBundles"))(bundleContext));
            { int index; for (index = 0; index < JR_len(bundleArray); index++) {
                JObject bundle;
                JString symbolicName;
                bundle = bundleArray[index];
                symbolicName = ((JString)((void * (*)(void *))JR_method(bundle, "getSymbolicName"))(bundle));
                if (symbolicName.compareTo((DesktopBundle_jclinit(), DesktopBundle_DESKTOP_SYMBOLIC_NAME)) == 0) {
                    this.bundle = bundle;
                }
            } }
        } else {
            JDialog textJDialog;
            textJDialog = (BasicTextJDialog { }).jinit_BasicTextJDialog_1(JR_lit("BundlContext is Null"));
            textJDialog.setVisible(true);
        }
      }
      return this;
   }
   virtual void start()
   {
        ((void (*)(void *))JR_method(this.bundle, "start_0"))(this.bundle);
   }
};

JString DesktopBundle_DESKTOP_SYMBOLIC_NAME;

void DesktopBundle_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   DesktopBundle_DESKTOP_SYMBOLIC_NAME = JR_lit("org.knopflerfish.bundle.desktop");
}


