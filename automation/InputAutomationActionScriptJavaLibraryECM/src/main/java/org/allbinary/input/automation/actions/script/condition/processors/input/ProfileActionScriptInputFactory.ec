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
import "ProfileActionScriptInputInterface"
import "DomSearchHelper"
import "KeyboardActionScriptInputData"
import "MouseActionScriptInputData"
import "MouseActionScriptInput"
import "KeyboardActionScriptInput"
import "Node"

public class ProfileActionScriptInputFactory : JObject
{
public:
   ProfileActionScriptInputFactory jinit_ProfileActionScriptInputFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void ProfileActionScriptInputFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject ProfileActionScriptInputFactory_getInstance1(Node node)
{
        JObject profileActionScriptInputInterface;
        profileActionScriptInputInterface = null;
        if (DomSearchHelper_getNodeNoThrow((KeyboardActionScriptInputData_jclinit(), KeyboardActionScriptInputData_NAME), node.getChildNodes()) != null) {
            profileActionScriptInputInterface = (KeyboardActionScriptInput { }).jinit_KeyboardActionScriptInput_1(node);
        } else if (DomSearchHelper_getNodeNoThrow((MouseActionScriptInputData_jclinit(), MouseActionScriptInputData_NAME), node.getChildNodes()) != null) {
            profileActionScriptInputInterface = (MouseActionScriptInput { }).jinit_MouseActionScriptInput_1(node);
        } else {
            JR_throw((Exception { }).jinit_Exception_1(JR_lit("No Such ActionScript Input")));
        }
        return profileActionScriptInputInterface;
}


