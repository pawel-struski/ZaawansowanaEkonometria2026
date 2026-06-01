/* ZAAWANSOWANA EKONOMETRIA gr 101 LAB 4 */


**********
*Wczytujemy dane dotyczące wynagrodzeń pracujących mężczyzn. 
bcuse wagepan, clear

*Definiujemy panelową strukturę danych - zmienna nr wskazuje na identyfikator respondenta, zmienna year na rok w którym zbierane były dane

xtset nr year
xtdescribe 
*Możemy zauważyć, że panel jest zbilansowany. Mamy 8 okresów (T) oraz 545 jednostki (N) co w sumie daje 4360 obserwacji. 

*Random effects

xtreg lwage educ exper married union, re
estimates store random /*zapisujemy wartości pod nazwą "random"*/

*LM test (H0:brak efektów indywidualnych, MNK jest bardziej efektywny niż RE, H1: efekty indywidualne są istotne, błędy losowe są skorelowane między obserwacjami z różnych okresów dla tej samej jednostki)
xttest0

*Fixed effects

xtreg lwage educ exper married union, fe
estimates store fixed /*zapisujemy wartości pod nazwą "fixed"*/

*Test Hausmana (H0: RE jest zgodny i efektywny, FE jest zgodny, H1: RE nie jest zgodny, FE jest zgodny)
hausman fixed random

*Nazwy przypisaliśmy dowolnie, Stata nie rozpozna co to jest zapisane jako "random" a co jako "fixed". Możemy sprawdzić pod tabelą z wynikami (b vs B) czy poprawnie zapisaliśmy wyniki dla RE i FE. 

*Dodajemy efekt czasowy (i.year)

xtreg lwage educ exper married union i.year, fe


/* ZADANIE 1 */

*Wczytaj dane o przestepczosci
use "http://fmwww.bc.edu/ec-p/data/wooldridge/crime4.dta", clear

*W jaki sposób można próbować walczyć z przestępczością i jaka jest zależność między "zbrodnią i karą"? Czy bardziej surowe kary są skutecznie odstraszającym narzędziem czy może istotne jest prawdopodobieństwo bycia złapanym? Aby odpowiedzieć na to pytanie, skonstruuj model w którym liczba przestępstw per capita aka wskaźnik przestępczości (lcrmrte) wyjaśniana będzie przez prawdopodobieństwo bycia aresztowanym (lprbarr), skazanym (lprbconv), skazanym na karę pozbawienia wolności (lprbpris) oraz średnią długość kary (lavgsen). Wszystkie zmienne w modelu są zlogarytmowane zatem interpretujemy oszacowania jako elastyczności (za oryginalnym artykułem).  

*2A. Zadeklaruj panelową strukturę danych. (county, year) 

xtset county year

*2B. Czy panel jest zbilansowany? Tak

xtdescribe

*2C. Oszacuj model pooled OLS.

reg lcrmrte lprbarr lprbconv lprbpris lavgsen

*2D. Oszacuj model RE. Sprawdź czy występują efekty indywidualne. 
xtreg lcrmrte lprbarr lprbconv lprbpris lavgsen, re
xttest0

*Odrzucamy H0, zatem efekty indywidualne są istotne czyli powinniśmy wykorzystać estymator RE a nie Pooled OLS.

*2E. Skomentuj oszacowania parametrów w modelu RE- czy znaki są zgodne z oczekiwaniami? Zinterpretuj elastyczności. 

*Wzrost prawdopodobieństwa aresztowania (lprbarr) o 1% powoduje spadek wskaźnika przestpczości o 0,318%
*Wzrost prawdopodobieństwa bycia skazanym (lprcov) o 1% powoduej spadek wskaźnika przestpczości o 0,193%
*Średnia długość kary (lavgsen) nie jest statystycznie istotną zmienną!

*2F. Oszacuj model FE. Przeprowadź test Hausmana i uzasadnij, który z modeli (pooled, RE, czy FE) powinniśmy wybrać. 

quietly xtreg lcrmrte lprbarr lprbconv lprbpris lavgsen, re
estimates store random2
quietly xtreg lcrmrte lprbarr lprbconv lprbpris lavgsen, fe
estimates store fixed2

hausman fixed2 random2
*Odrzucamy H0, zatem wybierzemy estymator FE. 

*2G. Odnosząc się do pytania postawionego w zadaniu - co ma istotny wpływ na decyzję o popełnieniu przestępstwa?

*Prawdopodobieństwo że zostaniemy złapani i ukrarani, a nie to jaka kara nas czeka. 













