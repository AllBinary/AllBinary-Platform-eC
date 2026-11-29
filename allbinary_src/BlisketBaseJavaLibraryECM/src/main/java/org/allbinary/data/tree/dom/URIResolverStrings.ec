/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.data.tree.dom
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"

public class URIResolverStrings : JObject
{
public:
   JString IMPORT_URL;
   JString ATTEMPT;
   JString BASE;
   JString NEW_PATH;
   JString NOTE;
   JString URL_GLOBAL;
   JString REQUIRED_EXTENSION;
   JString RESOLVE;

   void jfields_URIResolverStrings()
   {
    this.IMPORT_URL = JR_lit("/{import url}");
    this.ATTEMPT = JR_lit("attempt to use xsl:import: href=");
    this.BASE = JR_lit("\nBase= ");
    this.NEW_PATH = JR_lit("\nNew path= ");
    this.NOTE = JR_lit("\nNote: ");
    this.URL_GLOBAL = JR_lit(" is a urlglobal");
    this.REQUIRED_EXTENSION = JR_lit("\nRequired Extension: ");
    this.RESOLVE = JR_lit("resolve");
   }

   URIResolverStrings jinit_URIResolverStrings_0()
   {
      jinit_JObject_0();
      jfields_URIResolverStrings();
      return this;
   }
};

URIResolverStrings URIResolverStrings_instance;

void URIResolverStrings_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   URIResolverStrings_instance = (URIResolverStrings { }).jinit_URIResolverStrings_0();
}

URIResolverStrings URIResolverStrings_getInstance()
{
        return (URIResolverStrings_jclinit(), URIResolverStrings_instance);
}


