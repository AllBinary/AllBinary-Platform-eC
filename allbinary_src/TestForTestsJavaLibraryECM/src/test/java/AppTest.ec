// Generated Code Do Not Modify
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include <setjmp.h>
import "allbinary_java"
import "Assertions"

public class AppTest : JObject
{
public:

   AppTest jinit_AppTest_0()
   {
      jinit_JObject_0();
      return this;
   }
   virtual void testAddition()
   {
        Assertions_assertEquals(2, 1 + 1);
   }
   virtual void testStringEquality()
   {
        JString expected;
        JString actual;
        expected = JR_lit("Hello World!");
        actual = JR_lit("Hello World!");
        Assertions_assertEquals(expected, actual);
   }
   virtual void testBooleanAssertions()
   {
        Assertions_assertTrue(true);
        Assertions_assertFalse(false);
   }
};


void AppTest_jclinit()
{
   static bool jdone = false;
   if (jdone) return;
   jdone = true;
}


