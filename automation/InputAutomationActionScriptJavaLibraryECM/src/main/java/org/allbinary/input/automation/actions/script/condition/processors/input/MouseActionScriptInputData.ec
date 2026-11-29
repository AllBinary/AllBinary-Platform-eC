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

public class MouseActionScriptInputData : JObject
{
public:
   MouseActionScriptInputData jinit_MouseActionScriptInputData_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

JString MouseActionScriptInputData_NAME;
JString MouseActionScriptInputData_BUTTONS;
JString MouseActionScriptInputData_MOVE;
JString MouseActionScriptInputData_MOVE_X;
JString MouseActionScriptInputData_MOVE_Y;

void MouseActionScriptInputData_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   MouseActionScriptInputData_NAME = JR_lit("MOUSE_ACTION_INPUT_NAME");
   
   MouseActionScriptInputData_BUTTONS = JR_lit("MOUSE_ACTION_INPUT_BUTTONS");
   
   MouseActionScriptInputData_MOVE = JR_lit("MOUSE_ACTION_INPUT_MOVE");
   
   MouseActionScriptInputData_MOVE_X = JR_lit("MOUSE_ACTION_INPUT_MOVE_X");
   
   MouseActionScriptInputData_MOVE_Y = JR_lit("MOUSE_ACTION_INPUT_MOVE_Y");
}


