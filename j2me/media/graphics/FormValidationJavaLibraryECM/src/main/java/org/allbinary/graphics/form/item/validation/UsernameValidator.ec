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
// package org.allbinary.graphics.form.item.validation
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "TextFieldItemValidator"
import "ABTextFieldItem"

public class UsernameValidator : TextFieldItemValidator
{
public:
   UsernameValidator jinit_UsernameValidator_4(ABTextFieldItem textFieldItem, int min, int max, bool allowOnEmpty)
   {
      {
        jinit_TextFieldItemValidator_4(textFieldItem, min, max, allowOnEmpty);
      }
      return this;
   }
};


void UsernameValidator_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


