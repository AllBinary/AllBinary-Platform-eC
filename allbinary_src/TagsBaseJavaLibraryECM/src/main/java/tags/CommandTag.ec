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
// package tags
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "CustomTagSupport"
import "TagStrings"

public class CommandTag : CustomTagSupport
{
public:
   TagStrings tagStrings;
   JString command;

   void jfields_CommandTag()
   {
    this.tagStrings = TagStrings_getInstance();
   }
   CommandTag jinit_CommandTag_0()
   {
      jinit_CustomTagSupport_0();
      jfields_CommandTag();
      {
      }
      return this;
   }
   virtual void setCommand(JString command)
   {
        this.command = command;
   }
   virtual JString getCommand()
   {
        return this.command;
   }
};


void CommandTag_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


