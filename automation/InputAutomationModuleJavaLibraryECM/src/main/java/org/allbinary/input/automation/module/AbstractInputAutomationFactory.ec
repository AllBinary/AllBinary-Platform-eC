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
// package org.allbinary.input.automation.module
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "InputAutomationModuleFactoryInterface"
import "JPanel"
import "HelpSet"
import "URL"
import "JavaHelpUtil"

public class AbstractInputAutomationFactory : InputAutomationModuleFactoryInterface
{
public:
   JString name;
   JPanel jPanel;
   HelpSet helpSet;
   AbstractInputAutomationFactory jinit_AbstractInputAutomationFactory_3(JString name, JPanel jPanel, HelpSet helpSet)
   {
      jinit_InputAutomationModuleFactoryInterface_0();
      {
        this.name = name;
        this.jPanel = jPanel;
        this.helpSet = helpSet;
      }
      return this;
   }
   AbstractInputAutomationFactory jinit_AbstractInputAutomationFactory_2(JString name, JPanel jPanel)
   {
      JavaHelpUtil jtemp2;
      jinit_InputAutomationModuleFactoryInterface_0();
      {
        URL url;
        this.name = name;
        this.jPanel = jPanel;
        
        url = JR_getClass(this).getResource(JR_lit("/help/Help.hs"));
        jtemp2 = JavaHelpUtil_getInstance();
        this.helpSet = jtemp2.getHelpSet_1_URL(url);
      }
      return this;
   }
   virtual JString getName()
   {
        return this.name;
   }
   virtual JPanel getConfigurationJPanel()
   {
        return this.jPanel;
   }
   virtual HelpSet getHelpSet()
   {
        return this.helpSet;
   }
};


void AbstractInputAutomationFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


