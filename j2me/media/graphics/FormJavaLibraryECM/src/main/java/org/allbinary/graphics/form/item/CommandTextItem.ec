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
// package org.allbinary.graphics.form.item
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "ABTextItem"
import "Command"
import "BasicColor"

public class CommandTextItem : ABTextItem
{
public:
   Command command;
   CommandTextItem jinit_CommandTextItem_5(Command command, int layout, JString altText, BasicColor backgroundBasicColor, BasicColor foregroundBasicColor)
   {
      {
        jinit_ABTextItem_5(command.getLabel_0(), layout, altText, backgroundBasicColor, foregroundBasicColor);
        this.command = command;
      }
      return this;
   }
   virtual bool isFocusable()
   {
        return true;
   }
   virtual Command getCommand()
   {
        return this.command;
   }
};


void CommandTextItem_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


