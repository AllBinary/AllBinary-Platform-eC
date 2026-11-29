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
// package org.allbinary.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "KeyEvent"

public class KeyUtil : JObject
{
public:
   KeyUtil jinit_KeyUtil_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};


void KeyUtil_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}

bool KeyUtil_isNormallyDisplayed(int keyCode)
{
        {
            int64 jswitch1 = keyCode;
            bool jswitchCase1 = false;
            bool jswitchAny1 = (jswitch1 == KeyEvent_VK_SPACE || jswitch1 == KeyEvent_VK_COMMA || jswitch1 == KeyEvent_VK_MINUS || jswitch1 == KeyEvent_VK_PERIOD || jswitch1 == KeyEvent_VK_SLASH || jswitch1 == KeyEvent_VK_0 || jswitch1 == KeyEvent_VK_1 || jswitch1 == KeyEvent_VK_2 || jswitch1 == KeyEvent_VK_3 || jswitch1 == KeyEvent_VK_4 || jswitch1 == KeyEvent_VK_5 || jswitch1 == KeyEvent_VK_6 || jswitch1 == KeyEvent_VK_7 || jswitch1 == KeyEvent_VK_8 || jswitch1 == KeyEvent_VK_9 || jswitch1 == KeyEvent_VK_SEMICOLON || jswitch1 == KeyEvent_VK_EQUALS || jswitch1 == KeyEvent_VK_A || jswitch1 == KeyEvent_VK_B || jswitch1 == KeyEvent_VK_C || jswitch1 == KeyEvent_VK_D || jswitch1 == KeyEvent_VK_E || jswitch1 == KeyEvent_VK_F || jswitch1 == KeyEvent_VK_G || jswitch1 == KeyEvent_VK_H || jswitch1 == KeyEvent_VK_I || jswitch1 == KeyEvent_VK_J || jswitch1 == KeyEvent_VK_K || jswitch1 == KeyEvent_VK_L || jswitch1 == KeyEvent_VK_M || jswitch1 == KeyEvent_VK_N || jswitch1 == KeyEvent_VK_O || jswitch1 == KeyEvent_VK_P || jswitch1 == KeyEvent_VK_Q || jswitch1 == KeyEvent_VK_R || jswitch1 == KeyEvent_VK_S || jswitch1 == KeyEvent_VK_T || jswitch1 == KeyEvent_VK_U || jswitch1 == KeyEvent_VK_V || jswitch1 == KeyEvent_VK_W || jswitch1 == KeyEvent_VK_X || jswitch1 == KeyEvent_VK_Y || jswitch1 == KeyEvent_VK_Z || jswitch1 == KeyEvent_VK_OPEN_BRACKET || jswitch1 == KeyEvent_VK_BACK_SLASH || jswitch1 == KeyEvent_VK_CLOSE_BRACKET || jswitch1 == KeyEvent_VK_NUMPAD0 || jswitch1 == KeyEvent_VK_NUMPAD1 || jswitch1 == KeyEvent_VK_NUMPAD2 || jswitch1 == KeyEvent_VK_NUMPAD3 || jswitch1 == KeyEvent_VK_NUMPAD4 || jswitch1 == KeyEvent_VK_NUMPAD5 || jswitch1 == KeyEvent_VK_NUMPAD6 || jswitch1 == KeyEvent_VK_NUMPAD7 || jswitch1 == KeyEvent_VK_NUMPAD8 || jswitch1 == KeyEvent_VK_NUMPAD9 || jswitch1 == KeyEvent_VK_MULTIPLY || jswitch1 == KeyEvent_VK_ADD || jswitch1 == KeyEvent_VK_SEPARATER || jswitch1 == KeyEvent_VK_SUBTRACT || jswitch1 == KeyEvent_VK_DECIMAL || jswitch1 == KeyEvent_VK_DIVIDE);
            if (jswitchCase1 || (jswitch1 == KeyEvent_VK_SPACE || jswitch1 == KeyEvent_VK_COMMA || jswitch1 == KeyEvent_VK_MINUS || jswitch1 == KeyEvent_VK_PERIOD || jswitch1 == KeyEvent_VK_SLASH || jswitch1 == KeyEvent_VK_0 || jswitch1 == KeyEvent_VK_1 || jswitch1 == KeyEvent_VK_2 || jswitch1 == KeyEvent_VK_3 || jswitch1 == KeyEvent_VK_4 || jswitch1 == KeyEvent_VK_5 || jswitch1 == KeyEvent_VK_6 || jswitch1 == KeyEvent_VK_7 || jswitch1 == KeyEvent_VK_8 || jswitch1 == KeyEvent_VK_9 || jswitch1 == KeyEvent_VK_SEMICOLON || jswitch1 == KeyEvent_VK_EQUALS || jswitch1 == KeyEvent_VK_A || jswitch1 == KeyEvent_VK_B || jswitch1 == KeyEvent_VK_C || jswitch1 == KeyEvent_VK_D || jswitch1 == KeyEvent_VK_E || jswitch1 == KeyEvent_VK_F || jswitch1 == KeyEvent_VK_G || jswitch1 == KeyEvent_VK_H || jswitch1 == KeyEvent_VK_I || jswitch1 == KeyEvent_VK_J || jswitch1 == KeyEvent_VK_K || jswitch1 == KeyEvent_VK_L || jswitch1 == KeyEvent_VK_M || jswitch1 == KeyEvent_VK_N || jswitch1 == KeyEvent_VK_O || jswitch1 == KeyEvent_VK_P || jswitch1 == KeyEvent_VK_Q || jswitch1 == KeyEvent_VK_R || jswitch1 == KeyEvent_VK_S || jswitch1 == KeyEvent_VK_T || jswitch1 == KeyEvent_VK_U || jswitch1 == KeyEvent_VK_V || jswitch1 == KeyEvent_VK_W || jswitch1 == KeyEvent_VK_X || jswitch1 == KeyEvent_VK_Y || jswitch1 == KeyEvent_VK_Z || jswitch1 == KeyEvent_VK_OPEN_BRACKET || jswitch1 == KeyEvent_VK_BACK_SLASH || jswitch1 == KeyEvent_VK_CLOSE_BRACKET || jswitch1 == KeyEvent_VK_NUMPAD0 || jswitch1 == KeyEvent_VK_NUMPAD1 || jswitch1 == KeyEvent_VK_NUMPAD2 || jswitch1 == KeyEvent_VK_NUMPAD3 || jswitch1 == KeyEvent_VK_NUMPAD4 || jswitch1 == KeyEvent_VK_NUMPAD5 || jswitch1 == KeyEvent_VK_NUMPAD6 || jswitch1 == KeyEvent_VK_NUMPAD7 || jswitch1 == KeyEvent_VK_NUMPAD8 || jswitch1 == KeyEvent_VK_NUMPAD9 || jswitch1 == KeyEvent_VK_MULTIPLY || jswitch1 == KeyEvent_VK_ADD || jswitch1 == KeyEvent_VK_SEPARATER || jswitch1 == KeyEvent_VK_SUBTRACT || jswitch1 == KeyEvent_VK_DECIMAL || jswitch1 == KeyEvent_VK_DIVIDE)) {
                jswitchCase1 = true; {
                return true; }
            }
            if (jswitchCase1 || !jswitchAny1) {
                jswitchCase1 = true; {
                return false; }
            }
            jswitchEnd1: ;
        }
}


