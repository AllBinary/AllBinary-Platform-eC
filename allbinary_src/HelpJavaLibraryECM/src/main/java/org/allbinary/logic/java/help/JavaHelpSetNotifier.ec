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
// package org.allbinary.logic.java.help
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "BasicArrayListD"
import "BasicArrayList"
import "URL"
import "HelpSet"

public class JavaHelpSetNotifier : JObject
{
public:
   JavaHelpSetNotifier jinit_JavaHelpSetNotifier_0()
   {
      jinit_JObject_0();
      {
      }
      return this;
   }
};

BasicArrayList JavaHelpSetNotifier_vector;

void JavaHelpSetNotifier_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
   
   JavaHelpSetNotifier_vector = (BasicArrayListD { }).jinit_BasicArrayListD_0();
}

BasicArrayList JavaHelpSetNotifier_get_()
{
        return (JavaHelpSetNotifier_jclinit(), JavaHelpSetNotifier_vector);
}

bool JavaHelpSetNotifier_isNotified(HelpSet helpSet)
{
      JString jtemp1;
        bool isNotified;
        URL url;
        int size;
        JObject * urlArray;
        isNotified = false;
        url = helpSet.getHelpSetURL();
        size = (JavaHelpSetNotifier_jclinit(), JavaHelpSetNotifier_vector).size();
        urlArray = (JavaHelpSetNotifier_jclinit(), JavaHelpSetNotifier_vector).toArray();
        { int i; for (i = 0; i < size; i++) {
            URL nextURL;
            nextURL = ((URL)(urlArray[i]));
            jtemp1 = url.toString();
            if (jtemp1.compareTo(nextURL.toString()) == 0) {
                isNotified = true;
            }
        } }
        (JavaHelpSetNotifier_jclinit(), JavaHelpSetNotifier_vector).add(url);
        return isNotified;
}


