// Generated Code Do Not Modify
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "KeyEvent"
import "Canvas"

public class AndroidNumberKeyToJ2MECanvasNumberKey : JObject
{
public:
   AndroidNumberKeyToJ2MECanvasNumberKey jinit_AndroidNumberKeyToJ2MECanvasNumberKey_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

int * AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap;

void AndroidNumberKeyToJ2MECanvasNumberKey_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap = ((int *) JR_newArray(sizeof(int), 17));
}

void AndroidNumberKeyToJ2MECanvasNumberKey_init()
{
        (AndroidNumberKeyToJ2MECanvasNumberKey_jclinit(), AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap)[KeyEvent_KEYCODE_0] = (Canvas_jclinit(), Canvas_KEY_NUM0);
        (AndroidNumberKeyToJ2MECanvasNumberKey_jclinit(), AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap)[KeyEvent_KEYCODE_1] = (Canvas_jclinit(), Canvas_KEY_NUM1);
        (AndroidNumberKeyToJ2MECanvasNumberKey_jclinit(), AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap)[KeyEvent_KEYCODE_2] = (Canvas_jclinit(), Canvas_KEY_NUM2);
        (AndroidNumberKeyToJ2MECanvasNumberKey_jclinit(), AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap)[KeyEvent_KEYCODE_3] = (Canvas_jclinit(), Canvas_KEY_NUM3);
        (AndroidNumberKeyToJ2MECanvasNumberKey_jclinit(), AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap)[KeyEvent_KEYCODE_4] = (Canvas_jclinit(), Canvas_KEY_NUM4);
        (AndroidNumberKeyToJ2MECanvasNumberKey_jclinit(), AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap)[KeyEvent_KEYCODE_5] = (Canvas_jclinit(), Canvas_KEY_NUM5);
        (AndroidNumberKeyToJ2MECanvasNumberKey_jclinit(), AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap)[KeyEvent_KEYCODE_6] = (Canvas_jclinit(), Canvas_KEY_NUM6);
        (AndroidNumberKeyToJ2MECanvasNumberKey_jclinit(), AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap)[KeyEvent_KEYCODE_7] = (Canvas_jclinit(), Canvas_KEY_NUM7);
        (AndroidNumberKeyToJ2MECanvasNumberKey_jclinit(), AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap)[KeyEvent_KEYCODE_8] = (Canvas_jclinit(), Canvas_KEY_NUM8);
        (AndroidNumberKeyToJ2MECanvasNumberKey_jclinit(), AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap)[KeyEvent_KEYCODE_9] = (Canvas_jclinit(), Canvas_KEY_NUM9);
}

int AndroidNumberKeyToJ2MECanvasNumberKey_getKey(int key)
{
        if (key < JR_len((AndroidNumberKeyToJ2MECanvasNumberKey_jclinit(), AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap))) {
            int value;
            value = (AndroidNumberKeyToJ2MECanvasNumberKey_jclinit(), AndroidNumberKeyToJ2MECanvasNumberKey_androidtoJavaMicroEditionKeyMap)[key];
            if (value != 0) {
                return value;
            }
        }
        return key;
}


