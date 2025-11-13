import { useEffect, useState } from "react"
import axios from "axios";
import Cards from "../components/Cards";

export interface PokeInfo{
    id: number;
    name:string;
    elements:{id:number; name:string; color:string}[];
    hp:number;
    image_url:string;
    abilities:{id:number; name:string; description:string; power:number}[];
}

const Pokedex = () => {
    const [pokemonData, setPokemonData] = useState<PokeInfo[]>([]);
    const [hasError, setHasError] = useState<boolean>(false);

    useEffect(()=>{
        const fetchData = async() => {
            try{
            const response = await axios.get("http://localhost:3000/pokemons");
            const data = response.data;
            setPokemonData(data);
            } catch (error: unknown) {
                setHasError(true);
                console.log(error)
            }
        }
        fetchData();
        
    },[])

    if (hasError) {
        return <div className="text-red-500">Failed to load Pokémon data.</div>;
    }

    return (
    <div className="bg-cyan-200 box-border flex flex-wrap gap-10 justify-center p-10">
        {pokemonData.length===0 ? ( <div>Loading Pokémon...</div>) : 
        ( pokemonData.map((pokemon) => {
            return <Cards pokemonInfo={pokemon} key={pokemon.id} />
        }))}
    </div>
    )
}

export default Pokedex