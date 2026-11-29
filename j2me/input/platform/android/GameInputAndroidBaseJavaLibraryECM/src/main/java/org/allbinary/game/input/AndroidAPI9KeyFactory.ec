// Generated Code Do Not Modify
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AndroidKeyFactory"
import "NullUtil"
import "AndroidGameKey"
import "KeyEvent"

public class AndroidAPI9KeyFactory : AndroidKeyFactory
{
public:
   AndroidAPI9KeyFactory jinit_AndroidAPI9KeyFactory_0()
   {
      jinit_AndroidKeyFactory_0();
      {
        this.KEYCODE_BUTTON_L1 = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_L1, JR_lit("BUTTON L1"));
        this.KEYCODE_BUTTON_R1 = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_R1, JR_lit("BUTTON R1"));
        this.KEYCODE_BUTTON_THUMBR = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_THUMBR, JR_lit("BUTTON THUMBR"));
        this.KEYCODE_BUTTON_THUMBL = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_THUMBL, JR_lit("BUTTON THUMBL"));
        this.KEYCODE_BUTTON_START = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_START, JR_lit("BUTTON START"));
        this.KEYCODE_BUTTON_MODE = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_MODE, JR_lit("BUTTON MODE"));
        this.KEYCODE_BUTTON_B = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_B, JR_lit("BUTTON B"));
        this.KEYCODE_BUTTON_A = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_A, JR_lit("BUTTON A"));
        this.KEYCODE_BUTTON_X = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_X, JR_lit("BUTTON X"));
        this.KEYCODE_BUTTON_Y = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_Y, JR_lit("BUTTON Y"));
        this.KEYCODE_BUTTON_L2 = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_L2, JR_lit("BUTTON L2"));
        this.KEYCODE_BUTTON_R2 = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_R2, JR_lit("BUTTON R2"));
        this.KEYCODE_BUTTON_SELECT = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_SELECT, JR_lit("BUTTON SELECT"));
        this.KEYCODE_BUTTON_C = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_C, JR_lit("BUTTON C"));
        this.KEYCODE_BUTTON_Z = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_Z, JR_lit("BUTTON Z"));
      }
      return this;
   }
};

JObject AndroidAPI9KeyFactory_instance;

void AndroidAPI9KeyFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   AndroidAPI9KeyFactory_instance = jtemp1.NULL_OBJECT;
}

AndroidAPI9KeyFactory AndroidAPI9KeyFactory_getInstance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((AndroidAPI9KeyFactory_jclinit(), AndroidAPI9KeyFactory_instance) == jtemp2.NULL_OBJECT) {
            AndroidAPI9KeyFactory_instance = (AndroidAPI9KeyFactory { }).jinit_AndroidAPI9KeyFactory_0();
        }
        return ((AndroidAPI9KeyFactory)((AndroidAPI9KeyFactory_jclinit(), AndroidAPI9KeyFactory_instance)));
}


