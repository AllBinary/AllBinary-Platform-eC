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
// package org.allbinary.logic.control.contraints.display.browser
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "DisplayInBrowserContraintsInterface"
import "Node"

public class DisplayInBrowserContraints : JObject
{
public:
   bool frameable;
   bool mountable;
   bool quickFrameable;
   JString mountedLink;

   bool jimplements(const char * jname)
   {
      return !strcmp(jname, "DisplayInBrowserContraintsInterface") || JObject::jimplements(jname);
   }
   DisplayInBrowserContraints jinit_DisplayInBrowserContraints_1(Node node)
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
   virtual bool isMountable()
   {
        return this.mountable;
   }
   virtual void setMountable(bool mountable)
   {
        this.mountable = mountable;
   }
   virtual bool isFrameable()
   {
        return this.frameable;
   }
   virtual void setFrameable(bool frameable)
   {
        this.frameable = frameable;
   }
   virtual bool isQuickFrameable()
   {
        return this.quickFrameable;
   }
   virtual void setQuickFrameable(bool quickFrameable)
   {
        this.quickFrameable = quickFrameable;
   }
   virtual JString getMountedLink()
   {
        return this.mountedLink;
   }
   virtual void setMountedLink(JString mountedLink)
   {
        this.mountedLink = mountedLink;
   }
};


void DisplayInBrowserContraints_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


