/*
 * 
 * To change this license header, choose License Headers in Project Properties. 
 * To change this template file, choose Tools | Templates 
 * and open the template in the editor.  
 */
// Generated Code Do Not Modify
// package org.allbinary.input.automation.actions.script
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "JTreeInterface"

public class JTreeInterfaceFactory : JObject
{
public:
   JObject jTreeInterface;

   JTreeInterfaceFactory jinit_JTreeInterfaceFactory_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void set_(JObject jTreeInterface)
   {
        this.jTreeInterface = jTreeInterface;
   }
   virtual JObject getJTreeInterface()
   {
        return this.jTreeInterface;
   }
};

JTreeInterfaceFactory JTreeInterfaceFactory_instance;

void JTreeInterfaceFactory_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   JTreeInterfaceFactory_instance = (JTreeInterfaceFactory { }).jinit_JTreeInterfaceFactory_0();
}

JTreeInterfaceFactory JTreeInterfaceFactory_getInstance()
{
        return (JTreeInterfaceFactory_jclinit(), JTreeInterfaceFactory_instance);
}


