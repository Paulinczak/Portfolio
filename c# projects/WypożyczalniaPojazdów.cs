using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using System.Linq;

interface IPojazd
{
    void Ruszaj();
}
abstract class Pojazd : IPojazd
{
    public int id { get; private set; }
    public string marka { get; private set; }
    public string model { get; private set; }
    public double koszt { get; private set; }
    public bool dostepny { get; set; }
    public Pojazd(int id, string marka, string model, double koszt, bool dostepny = true)
    {
        this.id = id;
        this.model = model;
        this.marka = marka;
        this.koszt = koszt;
        this.dostepny = dostepny;
    }
    public abstract void Ruszaj();

    public override abstract string ToString();
    
}
class Samochod : Pojazd
{
    public Samochod(int id, string marka, string model, double koszt, bool dostepny=true): base(id, marka, model, koszt, dostepny) {}

    public override void Ruszaj()
    {
        Console.WriteLine("Wciśnij sprzęgło, przekręć kluczyk i ruszaj!");
    }
    public override string ToString()
    {
        string status;
        if (dostepny) 
        {
            status = "Dostępny";
        } 
        else 
        {
            status = "Wypożyczony";
        }
        return $"[{status}] Samochód ID: {id:000} - {marka} {model} ({koszt} zł/dzień)";
    }
}
class Skuter : Pojazd
{
    public Skuter(int id, string marka, string model, double koszt, bool dostepny=true) : base (id, marka, model, koszt, dostepny) {}
    public void Kask()
    {
        Console.WriteLine("Załóż kask przed rozpoczęciem jazdy.");
    }
    public override void Ruszaj()
    {
        Console.WriteLine("Przekręć kluczyk i energicznie kopnij starter nożny.");
    }
    public override string ToString()
    {
        string status;
        if (dostepny) 
        {
            status = "Dostępny";
        } 
        else 
        {
            status = "Wypożyczony";
        }
        return $"[{status}] Skuter ID: {id:000} - {marka} {model} ({koszt} zł/dzień)";
    }
}
class Dostawczak : Pojazd
{
    public Dostawczak(int id, string marka, string model, double koszt, bool dostepny=true) : base (id, marka, model, koszt, dostepny) {}

    public void Ładunek()
    {
        Console.WriteLine("Zwracając samochód nie zostawiaj żadnych ładunków w przestrzeni ładunkowej!");
    }

    public override void Ruszaj()
    {
        Console.WriteLine("Przygotuj samochód do jazdy i ruszaj w drogę!");
    }
    public override string ToString()
    {
        string status;
        if (dostepny) 
        {
            status = "Dostępny";
        } 
        else 
        {
            status = "Wypożyczony";
        }
        return $"[{status}] Dostawczak ID: {id:000} - {marka} {model} ({koszt} zł/dzień)";
    }
}

class Ciezarowka : Pojazd
{
    public Ciezarowka(int id, string marka, string model, double koszt, bool dostepny=true) : base (id, marka, model, koszt, dostepny) {}

    public void Uprawnienia()
    {
        Console.WriteLine("Pamietaj! Aby prowadzić pojazdy ciężarowe, trzeba posiadać uprawnienia do kierowania pojazdami kategorii C.");
    }
    public override void Ruszaj()
    {
        Console.WriteLine("Ustaw wygodnie fotel, ustaw lusterka i ruszaj w drogę!");
    }
    public override string ToString()
    {
        string status;
        if (dostepny) 
        {
            status = "Dostępny";
        } 
        else 
        {
            status = "Wypożyczony";
        }
        return $"[{status}] Ciężarówka ID: {id:000} - {marka} {model} ({koszt} zł/dzień)";
    }
}

public class Program
{
    static void Menu()
    {
        Console.WriteLine("WYPOŻYCZALNIA POJAZDÓW");
        Console.WriteLine("-------------------------------");
        Console.WriteLine("1.Zobacz listę dostępnych pojazdów");
        Console.WriteLine("2.Wypożycz pojazd");
        Console.WriteLine("3.Zwróć pojazd");
        Console.WriteLine("4.Zakończ program");
        Console.WriteLine("-------------------------------");
        Console.WriteLine("Wybierz opcję:");
    }
    static void Powrot()
    {
        Console.WriteLine("\nNaciśnij dowolny guzik, aby wrócić do menu.");
        Console.ReadKey();
    }
    public static void Main(string[] args)
    {
            Console.OutputEncoding = System.Text.Encoding.UTF8;
            Console.InputEncoding = System.Text.Encoding.UTF8;

        List<Pojazd> pojazdy = new List<Pojazd>
        {
            new Samochod(1, "Fiat", "500", 110),
            new Samochod(2, "Toyota", "Corolla", 120),
            new Samochod(3, "Mazda", "Miata", 90),
            new Skuter(4, "Vespa", "Primavera", 60),
            new Skuter(5, "Honda", "SH125", 50),
            new Dostawczak(6, "Fiat", "Ducato", 200),
            new Dostawczak(7, "Ford", "Transit", 180),
            new Dostawczak(8, "Mercedes", "Sprinter", 250),
            new Ciezarowka(9, "Volvo", "FH", 500),
            new Ciezarowka(10, "DAF", "XF", 480),
            new Ciezarowka(11, "Star", "266", 1000)
        };


        int wybor;
        while(true)
        {
            Menu();
            int.TryParse(Console.ReadLine(), out wybor);
            if(wybor == 1)
            {
                Console.WriteLine("Dostępne Pojazdy:");
                foreach(Pojazd p in pojazdy)
                {
                    Console.WriteLine(p.ToString());
                }
                Console.WriteLine("");
                Powrot();

            }
            else if(wybor == 2)
            { 
                Console.WriteLine("Podaj numer identyfikacyjny pojazdu, który chcesz wypożyczyć");
                if(int.TryParse(Console.ReadLine(), out int numerId))
                {
                    Pojazd znaleziony = pojazdy.FirstOrDefault(p => p.id == numerId);
                    if (znaleziony == null)
                    {
                        Console.WriteLine("Nie znaleziono pojazdu o takim Id. Spróbuj ponownie.");
                        Powrot();
                    }
                    else if (!znaleziony.dostepny)
                    {
                        Console.WriteLine("Ten pojazd jest aktualnie wypożyczony!");
                        Powrot();
                    }
                    else
                    {
                        Console.WriteLine($"Wybrano: {znaleziony.marka} {znaleziony.model}");
                        Console.Write("Na ile dni chcesz go wypożyczyć?");
                        
                        if (int.TryParse(Console.ReadLine(), out int dni) && dni > 0)
                        {
                            znaleziony.dostepny = false; 
                            double kosztCalkowity = dni * znaleziony.koszt;

                            Console.WriteLine($"\nPomyślnie wypożyczono pojazd o ID: {znaleziony.id}!");
                            Console.WriteLine($"Koszt całkowity za {dni} dni wynosi: {kosztCalkowity} zł.");
                            
                            znaleziony.Ruszaj();
                            if (znaleziony is Skuter skuter)
                            {
                                skuter.Kask();
                            }
                            else if(znaleziony is Dostawczak dostawczak)
                            {
                                dostawczak.Ładunek();
                            }
                            else if(znaleziony is Ciezarowka ciezarowka)
                            {
                                ciezarowka.Uprawnienia();
                            }
                            Powrot();
                        }
                        else
                        {
                            Console.WriteLine("Błędna liczba dni. Podaj liczbę całkowitą i większą od 0.");
                            Powrot();
                        }  
                    }
                }
                else
                {   
                    Console.WriteLine("Błąd, prosze podać liczbę całkowitą:");
                    Powrot();
                }
            }
            else if(wybor == 3)
            {
                Console.Write("Podaj numer ID zwracanego pojazdu: ");
                if (int.TryParse(Console.ReadLine(), out int numerId))
                {
                    Pojazd znaleziony = pojazdy.FirstOrDefault(p => p.id == numerId);

                    if (znaleziony == null)
                    {
                        Console.WriteLine("Nie ma takiego pojazdu na liście.");
                        Powrot();
                    }
                    else if (znaleziony.dostepny)
                    {
                        Console.WriteLine("Ten pojazd już znajduje się w wypożyczalni (nie jest wypożyczony).");
                        Powrot();
                    }
                    else
                    {
                        znaleziony.dostepny = true;
                        Console.WriteLine("Dokonano zwrotu.");
                        Console.WriteLine("Dziękujemy za skorzystanie z naszej usługi, mamy nadzieję, że przejażdżka była udana!");
                        Powrot();
                    }
                }
                else
                {
                    Console.WriteLine("Błąd: ID musi być liczbą całkowitą.");
                    Powrot();
                }

            }

            else if(wybor == 4)
            {
                //  ZAKOŃCZENIE PROGRAMU
               Console.WriteLine("Do usłyszenia!");
               break;
            }
            else
            {
                Console.WriteLine("Błąd. Należy wybrać liczbę całkowitą z zakresu 1-4");
                Powrot();
            }
        }
    }
}


