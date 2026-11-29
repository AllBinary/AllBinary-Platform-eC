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
// package org.allbinary.input.automation.module.generic
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AbstractInputAutomationFactory"
import "InputAutomationModuleData"
import "GenericModuleConfigurationJPanel"
import "GenericProfile"
import "GenericInputAutomationAction"
import "InputAutomationActionInterface"
import "GenericInputAutomationWorker"
import "NoMotionRectangleConstraints"
import "NoImageComparatorConstraints"
import "RunnableInterface"

public class GenericModuleFactory : AbstractInputAutomationFactory
{
public:
   GenericModuleFactory jinit_GenericModuleFactory_0()
   {
      {
        jinit_AbstractInputAutomationFactory_2((GenericModuleFactory_jclinit(), GenericModuleFactory_NAME), (GenericModuleConfigurationJPanel { }).jinit_GenericModuleConfigurationJPanel_0());
      }
      return this;
   }
   virtual JObject getInstance()
   {
        GenericProfile genericProfile;
        JObject inputAutomationActionInterface;
        genericProfile = (((GenericModuleConfigurationJPanel)(this.getConfigurationJPanel()))).getSelectedGenericProfile();
        inputAutomationActionInterface = ((JObject)((GenericInputAutomationAction { }).jinit_GenericInputAutomationAction_0()));
        return ((JObject)((GenericInputAutomationWorker { }).jinit_GenericInputAutomationWorker_4(inputAutomationActionInterface, genericProfile, (NoMotionRectangleConstraints { }).jinit_NoMotionRectangleConstraints_0(), (NoImageComparatorConstraints { }).jinit_NoImageComparatorConstraints_0())));
   }
};

JString GenericModuleFactory_NAME;

void GenericModuleFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   GenericModuleFactory_NAME = JR_concat(JR_ofString(JR_lit("Generic")), JR_ofString((InputAutomationModuleData_jclinit(), InputAutomationModuleData_MODULE_NAME_END)));
}


