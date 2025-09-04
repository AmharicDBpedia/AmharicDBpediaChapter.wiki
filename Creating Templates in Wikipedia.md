> Last updated: 2025-09-04

# 2.2. Creating Templates in Wikipedia

Templates are reusable structures in Wikipedia, most commonly used for infoboxes. They help standardize the presentation of information across multiple pages (e.g., books, people, countries).

## To create a new template:

1. **Log in** to your Wikipedia account.

2. **Navigate to the template creation page**:  
   `https://[language].wikipedia.org/wiki/Template:YourTemplateName`  
   - Replace `[language]` with the language code (e.g., `am` for Amharic).  
   - Replace `YourTemplateName` with your desired template name.  

   **Example:**  
   `https://am.wikipedia.org/wiki/መለጠፊያ:የዩኒቨርሲቲ_መረጃ`

3. If the template does not exist, you’ll see a blank editor.  
   ![Screenshot 1](images/wikipedia_template_creation_1.png)

4. **Add template code** using **wikitext markup**.  
   A simple infobox template might look like this:

<pre>
&lt;noinclude&gt;
ይህ መለጠፊያ የዩኒቨርሲቲዎችን መረጃ ለማቅረብ ይጠቅማል።  

== መግለጫ ==
መለጠፊያው የዩኒቨርሲቲዎችን መረጃ በመዋቅር መግለጫ ለመያዝ ይረዳል።  

== ምሳሌ ==
&lt;pre&gt;
{{የዩኒቨርሲቲ መረጃ
 | ስም = አዲስ አበባ ዩኒቨርሲቲ
 | የተማሪዎች_ብዛት = 48,000
 | የሠራተኞች_ብዛት = 5,000
 | የተመሠረተበት_ዓመት = 1950
 | አይነት = ህዝባዊ
 | ከተማ = አዲስ አበባ
 | ሀገር = ኢትዮጵያ
 | ፕሬዚዳንት = ፕሮፌሰር ታደሰ መሀመድ
 | ካምፓስ = ማዕከላዊ ካምፓስ
 | ድህረ_ገፅ = https://www.aau.edu.et
}}
&lt;/pre&gt;

== የሚቀበለው የመረጃ ዓይነቶች ==
* ስም
* የተማሪዎች_ብዛት
* የሠራተኞች_ብዛት
* የተመሠረተበት_ዓመት
* አይነት
* ከተማ
* ሀገር
* ፕሬዚዳንት
* ካምፓስ
* ድህረ_ገፅ
&lt;/noinclude&gt;

{| class="wikitable" style="float:right; width: 45%; font-size: 90%;"
|+ style="background:#d9edf7; font-weight:bold; text-align:center;" | የዩኒቨርሲቲ መረጃ
! መረጃ !! አካል
|-
! ስም
| {{{ስም|}}}
|-
! የተማሪዎች ብዛት
| {{{የተማሪዎች_ብዛት|}}}
|-
! የሠራተኞች ብዛት
| {{{የሠራተኞች_ብዛት|}}}
|-
! የተመሠረተበት ዓመት
| {{{የተመሠረተበት_ዓመት|}}}
|-
! አይነት
| {{{አይነት|}}}
|-
! ከተማ
| {{{ከተማ|}}}
|-
! ሀገር
| {{{ሀገር|}}}
|-
! ፕሬዚዳንት
| {{{ፕሬዚዳንት|}}}
|-
! ካምፓስ
| {{{ካምፓስ|}}}
|-
! ድህረ_ገፅ
| {{{ድህረ_ገፅ|}}}
|}
</pre>

![Screenshot 2](images/wikipedia_template_creation_2.png)

5. **Add a short edit summary** (e.g., “University template created”) and click **Publish changes**.  
   ![Screenshot 3](images/wikipedia_template_creation_3.png)
