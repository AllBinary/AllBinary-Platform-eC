// Generated Code Do Not Modify
// package org.allbinary.game.input
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "AndroidAPI9KeyFactory"
import "NullUtil"
import "AndroidGameKey"
import "KeyEvent"

public class AndroidAPI12KeyFactory : AndroidAPI9KeyFactory
{
public:
   AndroidAPI12KeyFactory jinit_AndroidAPI12KeyFactory_0()
   {
      jinit_AndroidAPI9KeyFactory_0();
      {
        this.KEYCODE_BUTTON_1 = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_1, JR_lit("BUTTON 1"));
        this.KEYCODE_BUTTON_10 = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_10, JR_lit("BUTTON 10"));
        this.KEYCODE_BUTTON_11 = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_11, JR_lit("BUTTON 11"));
        this.KEYCODE_BUTTON_12 = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_12, JR_lit("BUTTON 12"));
        this.KEYCODE_BUTTON_13 = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_13, JR_lit("BUTTON 13"));
        this.KEYCODE_BUTTON_14 = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_14, JR_lit("BUTTON 14"));
        this.KEYCODE_BUTTON_15 = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_15, JR_lit("BUTTON 15"));
        this.KEYCODE_BUTTON_16 = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_16, JR_lit("BUTTON 16"));
        this.KEYCODE_BUTTON_2 = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_2, JR_lit("BUTTON 2"));
        this.KEYCODE_BUTTON_3 = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_3, JR_lit("BUTTON 3"));
        this.KEYCODE_BUTTON_4 = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_4, JR_lit("BUTTON 4"));
        this.KEYCODE_BUTTON_5 = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_5, JR_lit("BUTTON 5"));
        this.KEYCODE_BUTTON_6 = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_6, JR_lit("BUTTON 6"));
        this.KEYCODE_BUTTON_7 = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_7, JR_lit("BUTTON 7"));
        this.KEYCODE_BUTTON_8 = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_8, JR_lit("BUTTON 8"));
        this.KEYCODE_BUTTON_9 = (AndroidGameKey { }).jinit_AndroidGameKey_2(KeyEvent_KEYCODE_BUTTON_9, JR_lit("BUTTON 9"));
      }
      return this;
   }
};

JObject AndroidAPI12KeyFactory_instance12;

void AndroidAPI12KeyFactory_jclinit()
{
   static bool jdone = false;
      NullUtil jtemp1;
   if (jdone) return;
   jdone = true;
   jtemp1 = NullUtil_getInstance();
    
   AndroidAPI12KeyFactory_instance12 = jtemp1.NULL_OBJECT;
}

AndroidAPI12KeyFactory AndroidAPI12KeyFactory_getAPI12Instance()
{
      NullUtil jtemp2;
        jtemp2 = NullUtil_getInstance();
        if ((AndroidAPI12KeyFactory_jclinit(), AndroidAPI12KeyFactory_instance12) == jtemp2.NULL_OBJECT) {
            AndroidAPI12KeyFactory_instance12 = (AndroidAPI12KeyFactory { }).jinit_AndroidAPI12KeyFactory_0();
        }
        return ((AndroidAPI12KeyFactory)((AndroidAPI12KeyFactory_jclinit(), AndroidAPI12KeyFactory_instance12)));
}


