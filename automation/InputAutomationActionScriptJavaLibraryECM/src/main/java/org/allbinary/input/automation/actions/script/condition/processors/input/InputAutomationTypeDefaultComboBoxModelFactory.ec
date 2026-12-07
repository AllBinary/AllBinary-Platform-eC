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
// package org.allbinary.input.automation.actions.script.condition.processors.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DefaultComboBoxModel"
import "InputRobotFactory"
import "Set"

public class InputAutomationTypeDefaultComboBoxModelFactory : JObject
{
public:
   InputAutomationTypeDefaultComboBoxModelFactory jinit_InputAutomationTypeDefaultComboBoxModelFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void InputAutomationTypeDefaultComboBoxModelFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

DefaultComboBoxModel InputAutomationTypeDefaultComboBoxModelFactory_getInstance()
{
      ABHashtable jtemp1;
      InputRobotFactory jtemp2;
        DefaultComboBoxModel defaultComboBoxModel;
        JObject set_;
        JObject * nameArray;
        int size;
        defaultComboBoxModel = (DefaultComboBoxModel { }).jinit_DefaultComboBoxModel_0();
        jtemp2 = InputRobotFactory_getInstance();
        jtemp1 = jtemp2.get__0();
        set_ = jtemp1.keySet();
        nameArray = ((JObject *)((void * (*)(void *))JR_method(set_, "toArray"))(set_));
        size = JR_len(nameArray);
        { int index; for (index = 0; index < size; index++) {
            defaultComboBoxModel.addElement(((JString)(nameArray[index])));
        } }
        return defaultComboBoxModel;
}


