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
// package org.allbinary.input.automation.module.game.test
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbstractInputAutomationFactory"
import "InputAutomationModuleData"
import "BlankModuleConfigurationJPanel"
import "JPanel"
import "RunnableInterface"

public class TestModuleFactory : AbstractInputAutomationFactory
{
public:
   BlankModuleConfigurationJPanel blankModuleConfigurationJPanel;
   TestModuleFactory jinit_TestModuleFactory_0()
   {
      {
        jinit_AbstractInputAutomationFactory_2((TestModuleFactory_jclinit(), TestModuleFactory_NAME), (BlankModuleConfigurationJPanel { }).jinit_BlankModuleConfigurationJPanel_0());
      }
      return this;
   }
   virtual JString getName()
   {
        return (TestModuleFactory_jclinit(), TestModuleFactory_NAME);
   }
   virtual JPanel getConfigurationJPanel()
   {
        return this.blankModuleConfigurationJPanel;
   }
   virtual JObject getInstance()
   {
        return null;
   }
};

JString TestModuleFactory_NAME;

void TestModuleFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   TestModuleFactory_NAME = JR_concat(JR_ofString(JR_lit("Test New Game")), JR_ofString((InputAutomationModuleData_jclinit(), InputAutomationModuleData_MODULE_NAME_END)));
}


