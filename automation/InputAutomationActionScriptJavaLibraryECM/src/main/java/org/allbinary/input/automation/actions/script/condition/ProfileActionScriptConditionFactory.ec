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
// package org.allbinary.input.automation.actions.script.condition
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ProfileActionScriptConditionInterface"
import "DomSearchHelper"
import "ColorAtActionScriptConditionData"
import "TimeIntervalActionScriptConditionData"
import "AlwaysActionScriptConditionData"
import "AlwaysActionScriptCondition"
import "TimeIntervalActionScriptCondition"
import "ColorAtActionScriptCondition"
import "Node"

public class ProfileActionScriptConditionFactory : JObject
{
public:
   ProfileActionScriptConditionFactory jinit_ProfileActionScriptConditionFactory_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void ProfileActionScriptConditionFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

JObject ProfileActionScriptConditionFactory_getInstance1(Node node)
{
        JObject profileActionScriptConditionInterface;
        profileActionScriptConditionInterface = null;
        if (DomSearchHelper_getNodeNoThrow((ColorAtActionScriptConditionData_jclinit(), ColorAtActionScriptConditionData_NAME), node.getChildNodes()) != null) {
            profileActionScriptConditionInterface = (ColorAtActionScriptCondition { }).jinit_ColorAtActionScriptCondition_1(node);
        } else if (DomSearchHelper_getNodeNoThrow((TimeIntervalActionScriptConditionData_jclinit(), TimeIntervalActionScriptConditionData_NAME), node.getChildNodes()) != null) {
            profileActionScriptConditionInterface = (TimeIntervalActionScriptCondition { }).jinit_TimeIntervalActionScriptCondition_1(node);
        } else if (DomSearchHelper_getNodeNoThrow((AlwaysActionScriptConditionData_jclinit(), AlwaysActionScriptConditionData_NAME), node.getChildNodes()) != null) {
            profileActionScriptConditionInterface = (AlwaysActionScriptCondition { }).jinit_AlwaysActionScriptCondition_1(node);
        }
        return profileActionScriptConditionInterface;
}


